# Video Prompt Reverse Engineering

## Extract the facts first

- Run `muse.exec` with ffprobe on the reference video and record duration and size and resolution and frame rate and audio presence.

- Run the helper script at ~/workspace/custom-skills/video_prompt_reverse/scripts/analyze-video.sh with the video path and an output folder to extract frames at one frame per second.

- Read the extracted frames with `muse.read` in time order and do not trust a single still to describe a moving shot.

- Record what you actually observed for each fact and mark anything you could not see or hear as unknown.

## Build the shot list

- Split the video at every hard cut and every clear camera move and give each shot a start time and an end time in seconds.

- Describe each shot with framing and camera movement and subject action and lighting change in one short paragraph per shot.

- Note the opening shot and the closing shot separately because they set the hook and the ending card.

- Keep the total of the shot durations equal to the measured video duration and flag any gap you cannot explain.

## Reverse the product and style

- List the product material and color and shape and texture and light color and visible details for each shot where the product appears.

- Separate facts that belong to the product from facts that belong to the set and the background and the props.

- Name the visual style in plain words such as warm and organic or cold and minimal and support it with two concrete details from the frames.

- Turn every product fact into a replaceable slot so the same prompt works when the user swaps in a new product image.

## Reverse the music

- Run `muse.exec` with ffmpeg volumedetect on the audio track and record mean volume and max volume and whether any audio exists at all.

- Describe the music direction from mood and tempo and warmth and instrumentation in words the user can act on and do not invent a track title or artist.

- Match the music direction to the product materials and the light color and explain the match in one sentence.

- Offer one warmer alternative and one cooler alternative when the user has not named a preference.

## Write the reusable prompt

- Write a master prompt that fits one `media.generate_video` call and keep the user request verbatim as the first text entry and the new product image as the first image entry.

- Add a shot by shot section that follows the measured timeline and uses the same product slots in every shot.

- Give the prompt in the language the user is using and in English when the user works in Chinese and keep product names and URLs verbatim.

- Put the full prompt in a file under the task workspace and link it in the reply so the user can copy it later.

## Verify by regenerating

- Generate one test video with `media.generate_video` from the new product image and the master prompt and respect the limit of six videos per user message.

- Extract frames from the test video with the helper script and compare framing and product identity and light color against the reference frames.

- Report what matched and what drifted and fix the prompt wording for the drift before generating more segments.

- Build a long version only after the single test looks right by generating separate segments and trimming each segment to the same length and joining them with ffmpeg crossfades.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask for the brand name and the ending card text before rebuilding a video that ends on a logo screen.

- Ask for a second lifestyle scene when the reference video shows only one room and the user wants a full length version.

- Offer a still image version of the hero shot when the user needs a cover frame as well as a video.
