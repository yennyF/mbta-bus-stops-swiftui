# Stop Bus

<br />
   
<p align="left">
    This app lists nearby bus stops.
</p>

## Part 1: Welcome view

### 📝 Requirements

From the reference video, things I observed that are worth highlighting:

- The background slides until the black and white halves meet in the middle, and each piece of text animate with its own half
- While it slides, "busS" and "TOPS" animate separately, also "Listing Bus" and "Stops Near You".
- The text is not centered horizontally. This may be intentional, so the color change happens between two letters instead of in the middle of one.

### 💡 Approach

The animation resembles a masking technique. I had two options: use a mask, or split the text and animate each part with its own values to match the video as closely as possible.

Normally I would check with the team before going ahead, but for this assignment I had to decide on my own. It was a risky decision, because the requirements asked to match the video as closely as possible, and splitting the text might have gotten closer. I still chose the mask because:

- The color change always lines up with the background, so I don't need to keep separate animations or positions in sync.
- It's easier to change. To change the timing or the content, I only adjust the mask.
- It keeps the font's natural letter spacing. If I split the text, I would have to adjust the spacing by hand to make it look "right".

### 🧑‍🍳 Implementation

I placed two layers on top of each other and added a mask to the top one. As the mask slides, it reveals the layer underneath. I also added animations and delays to the text without splitting it.

NOTE: As a small hack, I added left padding to the text by hand so the color split doesn't fall in the middle of a letter. This makes it look closer to the video.

#### Small detours along the way

At first, I styled the Enter button by hand. Then I noticed the background was blurred, not just transparent, and realized it was Apple's built-in Liquid Glass style. Switching to it saved me a lot of time ⏳.

### 🥧 Result 

<p align="row">
<img src="https://cfqympsyipxugdmextnx.supabase.co/storage/v1/object/public/MBTA/landing_view.png" width="200">
</p>

#### Main files 
WelcomeView.swift

## Part 2: Nearby bus stop

### Requirements: 

