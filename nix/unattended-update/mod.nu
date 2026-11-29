export def main [
  image? = `~/.update.png`
] {
  let display = job spawn {
    try {
      fbv $image
    } catch {
      panic unattended_update::image_failiure
    }
  }
  cd /etc/nixos
  nix flake update
  try {
      nh os boot
  } catch {
    job kill $display
    panic unattended_update::build_failiure
  }
  systemctl poweroff
}

def panic [code] {
  let messages = [
      "I'm sorry :("
      "Ouch"
      "It wasn't my fault"
      "Whoops..."
      "Aw crap"
      "FUCK!"
      "_(x_x)_ <- the program rn"
      "Son of a bitch"
      "The system is down"
      "FLAGRANT SYSTEM ERROR\n\nComputer over.\nVirus = Very Yes."
      "\"Something just happened...\"\n\t- Alfred Coleman"
      "\"Oh... and the Compy, just peed my carpet\"\n\t- Strong Bad"
      "\"it's moments like this, folks, you go to lunch.\"\n\t- Bill Wurtz"
      "\"oh fuck, now everything's dead.\"\n\t- Bill Wurtz"
      "\"nice going, Genghis! i bet that will last a long time.\"\n\t- Bill Wurtz"
      "\"that's bullshit. this whole thing is bullshit. that's a scam. fuck the church. here's 95 reasons why.\"\n\t- Martin Luther"
  ]
  error make -u {msg: ($messages | get ( random int ..(($messages | length) - 1) ) ) code: $code}
}
