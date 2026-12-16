# Final Exam

I want to make a hurt texture. If I can do it, I would like to make the shader change to two of them.

<img width="641" height="357" alt="Screenshot 2026-12-07 234919" src="https://github.com/user-attachments/assets/7ef95338-608c-4016-9c4d-cfa0f38f863b" />
<img width="498" height="332" alt="Screenshot 2026-12-07 235053" src="https://github.com/user-attachments/assets/7c6fa54e-5abe-43bc-bb99-acfeb7c2492f" />

I ended up using the base texture with decal toggle to toggle a texture on top of another texture to change them, this way I don't need to use a normal map to keep the silhouette of the model while the texture changes.

<img width="1626" height="767" alt="Screenshot 2026-12-08 001121" src="https://github.com/user-attachments/assets/9c9ede5d-9385-460b-a845-99fb718071b4" />
<img width="1620" height="771" alt="Screenshot 2026-12-08 001130" src="https://github.com/user-attachments/assets/c3867c3d-42ab-4715-b394-b33aaa2040ad" />

In the code where the boss takes damage I can change the texture itself with the toggle and also change the base color to make it look like a third texture.
This is how it would look if I changed the color:

This is the code:

<img width="853" height="323" alt="image" src="https://github.com/user-attachments/assets/73ef5736-e156-4cdd-a2d0-98aed05cb663" />


<img width="1621" height="771" alt="Screenshot 2026-12-08 001337" src="https://github.com/user-attachments/assets/b9a42989-3b5a-408c-8b67-fc4cc415a98f" />
<img width="1622" height="767" alt="Screenshot 2026-12-08 001343" src="https://github.com/user-attachments/assets/16d900e1-d590-45fc-b37d-f9732729f703" />

For the next shader, I'll be using rim lighting to make the boss projectile. Since its simply a ball that changed the rim lighting, I'll try to change the rim factor from 1.0 - saturate(dot(viewDirWS, normalWS)) to 1.0 + saturate(dot(viewDirWS, normalWS));

<img width="725" height="262" alt="Screenshot 2026-12-08 002336" src="https://github.com/user-attachments/assets/a1ea9ccc-0782-4a3c-9050-45bdc0064a70" />
<img width="721" height="213" alt="Screenshot 2026-12-08 002351" src="https://github.com/user-attachments/assets/df07f772-f246-4d2f-b182-f8c43c71db89" />

I did so the same way I did the previous one, with a toggle that sets the rim factor to either - saturate(dot(viewDirWS, normalWS)) or + saturate(dot(viewDirWS, normalWS)).

<img width="956" height="542" alt="image" src="https://github.com/user-attachments/assets/f5ce45e6-859c-4853-aeb2-1fba7b088981" />

The image bellow shows a normal rim lighting.

<img width="1143" height="751" alt="Screenshot 2026-12-08 003320" src="https://github.com/user-attachments/assets/90b67289-ecd6-4d3c-9e51-ce8f236b08ce" />

The next picture shows the rim lighting reversed or + saturate(dot(viewDirWS, normalWS)).

<img width="1161" height="757" alt="Screenshot 2026-12-08 003329" src="https://github.com/user-attachments/assets/a797c36e-1097-4c2f-bfb7-188dbbf5de0b" />

I tried to make a water that would that would have a little wave side by side. So I got the base water shader given in class and added a simple UV scroll to make it look like its moving. Since I just want to make the texture move straight down and wave a little to the sides, I reused the wave already in the code and simply multiplied ScrollX by the wave. It is a little funny since it goes from -1 to 0 to 1, so it looks like the water is being zoomed in.
This is the code:

<img width="762" height="352" alt="image" src="https://github.com/user-attachments/assets/ff11574c-5291-48da-90e5-a5e70a5f368c" />

It can't really be seen moving since its a screen shot but I'll put the before and after the ScrollX wave happens.

<img width="543" height="232" alt="Screenshot 2026-12-08 010600" src="https://github.com/user-attachments/assets/e471c6b5-7d28-424e-bd16-800c99f7aa49" />
<img width="552" height="375" alt="Screenshot 2026-12-08 010544" src="https://github.com/user-attachments/assets/9ab88e9f-3e9a-498c-a0d3-00ac916d2e3c" />
<img width="518" height="297" alt="Screenshot 2026-12-08 010608" src="https://github.com/user-attachments/assets/a0a70469-cbb0-4a47-aacd-87ce01ff6e05" />

The pictures are in order of how it looks, after the last picture(When it looks like its zoomed in) it simply goes backwards, with the first picture being the beginning and end.

For the hologram, my idea was to make a hologram that follows the player charges, so while the player is charging for rocket attack, the hologram line would follow that charge.
What I ended up doing was creating a new variable(_Charge) that I could call in Player code and put that variable where the _LineSpeed would be. That way it i'll increase the speed of the lines as the _Charge rises. I also multiplied the line color by charge so when its 0, it becomes invisible and as it charges, the glow increases with it. I did it like this so both the speed and the glow would follow the same number instead of different variables, this way, it gives better feedback to the player.
This is the code:

<img width="948" height="682" alt="image" src="https://github.com/user-attachments/assets/71ce398f-ed43-4133-b357-65037dd764e2" />

The following is the hologram when the charge is 0, 5 and 10, the speed can't really be seen as its a screenshot but it does get faster as the number goes up:
Charge 0:
<img width="1122" height="761" alt="Screenshot 2026-12-08 013117" src="https://github.com/user-attachments/assets/5608aa32-8d3a-4234-a600-0cf9ef75baa9" />

Charge 5:
<img width="1142" height="763" alt="Screenshot 2026-12-08 013155" src="https://github.com/user-attachments/assets/635d87bd-8fb3-4e25-9bd9-8c0ac9ebb67f" />

Charge 10:
<img width="1152" height="768" alt="Screenshot 2026-12-08 013220" src="https://github.com/user-attachments/assets/9907dd2d-5443-45b8-8f5f-93eba29f827c" />
