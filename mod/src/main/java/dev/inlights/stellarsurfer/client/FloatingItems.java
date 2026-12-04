package dev.inlights.stellarsurfer.client;

import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.math.Axis;
import net.minecraft.client.Minecraft;
import net.minecraft.client.player.LocalPlayer;
import net.minecraft.client.renderer.ItemInHandRenderer;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.HumanoidArm;
import net.minecraft.world.item.CrossbowItem;
import net.minecraft.world.item.ItemDisplayContext;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.neoforged.neoforge.client.event.RenderHandEvent;

import java.lang.reflect.Method;

/**
 * First person, Stellar Surfer only: held items levitate above the open hand instead of being gripped
 * (main hand and off hand). The Surfer is recognised by the datapack's hidden marker effect
 * (infinite water breathing without particles, function stlboy:fig/mark).
 * Items being used (eating, drawing a bow...), maps and crossbows keep the vanilla rendering.
 * Fail-safe: on any error the vanilla rendering comes back for the rest of the session.
 */
public final class FloatingItems {
    private static boolean broken = false;
    private static Method renderArm, armTransform, attackTransform;

    private FloatingItems() {}

    static boolean isSurfer(LocalPlayer p) {
        MobEffectInstance m = p.getEffect(MobEffects.WATER_BREATHING);
        return m != null && m.isInfiniteDuration() && !m.isVisible();
    }

    private static void lookup() throws ReflectiveOperationException {
        if (renderArm != null) return;
        Class<ItemInHandRenderer> c = ItemInHandRenderer.class;
        renderArm = c.getDeclaredMethod("renderPlayerArm", PoseStack.class, MultiBufferSource.class, int.class, float.class, float.class, HumanoidArm.class);
        armTransform = c.getDeclaredMethod("applyItemArmTransform", PoseStack.class, HumanoidArm.class, float.class);
        attackTransform = c.getDeclaredMethod("applyItemArmAttackTransform", PoseStack.class, HumanoidArm.class, float.class);
        renderArm.setAccessible(true);
        armTransform.setAccessible(true);
        attackTransform.setAccessible(true);
    }

    public static void onRenderHand(RenderHandEvent e) {
        if (broken) return;
        try {
            Minecraft mc = Minecraft.getInstance();
            LocalPlayer p = mc.player;
            ItemStack stack = e.getItemStack();
            if (p == null || stack.isEmpty() || !isSurfer(p)) return;
            if (p.isUsingItem() && p.getUsedItemHand() == e.getHand()) return;
            if (stack.is(Items.FILLED_MAP) || stack.getItem() instanceof CrossbowItem) return;
            lookup();
            e.setCanceled(true);

            ItemInHandRenderer r = mc.getEntityRenderDispatcher().getItemInHandRenderer();
            PoseStack ps = e.getPoseStack();
            MultiBufferSource buf = e.getMultiBufferSource();
            int light = e.getPackedLight();
            boolean main = e.getHand() == InteractionHand.MAIN_HAND;
            HumanoidArm arm = main ? p.getMainArm() : p.getMainArm().getOpposite();
            boolean right = arm == HumanoidArm.RIGHT;
            float eq = e.getEquipProgress(), sw = main ? e.getSwingProgress() : 0f;

            // 1) the open hand (Figura draws its cosmic arm here when the avatar is loaded)
            if (!p.isInvisible()) {
                ps.pushPose();
                renderArm.invoke(r, ps, buf, light, eq, sw, arm);
                ps.popPose();
            }
            // 2) the item floats above the palm: slow bob, gentle sway, a slow turn
            float t = (p.tickCount + e.getPartialTick()) * 0.05f + (right ? 0f : 1.7f);
            ps.pushPose();
            armTransform.invoke(r, ps, arm, eq);
            attackTransform.invoke(r, ps, arm, sw);
            ps.translate((right ? 1 : -1) * 0.06f, 0.16f + 0.035f * Mth.sin(t * 2.1f), -0.04f);
            ps.mulPose(Axis.YP.rotationDegrees(Mth.sin(t) * 14f));
            ps.mulPose(Axis.ZP.rotationDegrees(Mth.sin(t * 1.3f) * 4f));
            ps.scale(0.85f, 0.85f, 0.85f);
            r.renderItem(p, stack, right ? ItemDisplayContext.FIRST_PERSON_RIGHT_HAND : ItemDisplayContext.FIRST_PERSON_LEFT_HAND,
                    !right, ps, buf, light);
            ps.popPose();
        } catch (Throwable t) {
            broken = true;
            ClientSetup.LOG.error("Floating first-person items disabled", t);
        }
    }
}
