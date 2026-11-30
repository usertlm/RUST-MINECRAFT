package dev.rustminecraftlab.mixin;

import dev.rustminecraftlab.client.RustMinecraftClient;
import net.minecraft.client.Minecraft;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

@Mixin(Minecraft.class)
public abstract class FrameMixin {
    @Inject(method = "runTick", at = @At("HEAD"))
    private void horizonFrame(boolean advanceGameTime, CallbackInfo callback) {
        RustMinecraftClient.frameStart();
    }
}
