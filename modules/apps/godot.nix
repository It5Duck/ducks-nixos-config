{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    godot# The main engine
    vulkan-tools # Graphics debugging
    cmake # For compiling projects
    pkg-config
  ];
  # Enable OpenGL
  hardware.graphics={
    enable = true;
    enable32Bit = true;
  };
  # ... other GPU/driver settings
}
