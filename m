Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797140614;
	b=YThMTFYayXxriJvWowxltsFqWQpNVN/CN/20IMLGLtH/cAe9HymrU++HsxAMT+QYhDwN
	 PQGmFyuxXjP/Y8t1Npl+c8khytX/JMj8kCuv5eN9oAIiqXs/Sh2qORivg83DuRKz14yNi
	 eCXhgpcs5X8cbA5nQt93SR2U7JeOcn1y3IkukT646zTjXmRDhNyEs7aFS+fzfq2pbyqvw
	 fl2hcymTvH4eVMiQqtMfW+JffdjHyyexHfLx1RJWU47t7duO8x/wCssAz1g5ELkkcWSC3
	 6ssnZm0QszukftnhatcJksh2KO8/nuudA2KjIczNfWQpvettHf5d0y8mTKc4S2OfK7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3v+5vXRD7P491Kuom3dxcbc+m+Ce+zglzgBiI9S2L5I=;
	b=gOQkztbxYzlz+eXI5UPsp0k+G/IkzN6YJcmVoKrEUbDD7wLwpBA5F9PFhcu3MOqJos5U
	 mbntukM9hSibZVuEf1isrLa5g2uVPQSgEkG1rnuTHf4hLW0COh2J54oWYc5PKxz9GhJCl
	 vi9KW8dxZOboE6sR6tMKZQuYRBn0qV2WsD0enl0XSwbUFtooIa+9HW7CQVy5k6RpAyL1w
	 +8ryW3r/ydt94uRvFOYPQh2DKdXU3oKjANRSrutzarYMz/EG+VkVlOU08GAJk2APZNKnH
	 epRnnpMxmFxi52wJR2pVGYtf9RAuj4MGrFALtGFpu+U4ZJ7RiUKppHQDU6RfHhNiT1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNLm0ZlV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9FE606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNLm0ZlV
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1525731f8f.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:43:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797140613; cv=none;
        d=google.com; s=arc-20260327;
        b=FANbUNzsfvQAmicPhwAVjlN/Ogkj98SE9jAadjljh5JDkdIzAG+KGc+XIsfRnRsmDS
         dX2oAIExwyUZZN+tc+j5zVFsIhMKzYij4/DPttHq3uou+CQH6z/yfB0BTFPFQOAYnHjq
         4wnwtH6U3vxBY0Rs1gRX7hlfxOoSh2c39lzNcOjNO+GFyrwuB3U+JpwJhJFbZMbsVFRt
         y+2/h1h2phrJuQMIwfqx7oyncIBxvuGeOkHHz8Q87TkkqeynEFXT5FtWW6asjQS/rBMI
         ND5ojEwvgKR/dc9raMZiVPM2b+j+HoyW0lA0oMyH7MGJuZSb0Oht1fUT9TWp+duWcGGt
         iGCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=3v+5vXRD7P491Kuom3dxcbc+m+Ce+zglzgBiI9S2L5I=;
        fh=cbEyJaNxb97MVvBewdGii+aUsb7+Qby7zTDk30GmkSg=;
        b=huL+LmCecYdLa5i1f9e8CDsTg2Y6UP3vnU/tPrkmDkO0AgRwFuYea7aQpzDM6EkkDx
         QiQ4yHd/P736lbhXEThIa1YiJlt5qsY84utCQWXB3VbMjebYkd7qHlLlLWGnZTK1hgCl
         ywXxt+drENIN+UxWF22Er86bR6bLHqZlt/grHGMRMnCAMhudOirjmfV1i9cU2noUIl/t
         kCs36zRYvueAO4RAITSRoTZVPBaaAHnOeVtBFgTBGq2zmdGpXKy1B92s+18TpcoTHexO
         L2Ky6f4IQ9Bk2w29z+rT6H4XGHXbR4r44xy6K4bAqFa4umO4yKz8e01QcZ2+WCj9h6ms
         p04w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797140613; x=1797745413; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3v+5vXRD7P491Kuom3dxcbc+m+Ce+zglzgBiI9S2L5I=;
        b=MNLm0ZlVortREtDekykL/YiqCP5yOY/5cciYapIJpGjpYX8ca6PJSG67vSZ03btT37
         Swj3gq0PDWK8OIfCY+DZzb5FyvIrlNHTIM6GMXDSkPEoL7lF6ba90W6S7Mg6CfDngkTN
         x50oHyTcF2dGEPekwCh0A8u4lRG+YznHLpiFzV/BxzobOyviEVG53phBh7XXCHIt7ju2
         9ViEFhsV3lXqhO2PVU6ZJOI3yMUsbPx4nxzvCVKdSMtiSfzRsFG8QhllgMx9RWdperUe
         vwQnwJKKHlNM2B8UsycHcvFKk4uh7FllpQQ988d2MkTTfU8Dj+Ft4uJVFHD+Tc4W0FeN
         1gDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797140613; x=1797745413;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3v+5vXRD7P491Kuom3dxcbc+m+Ce+zglzgBiI9S2L5I=;
        b=OkDrhsHyQQ9eX+k5u5d/M3VzEAeMW0tW2Uwdy9zQ3VS8besSeyKohKGAGHjNGSdvEl
         5B6FIMP5YkHL+/priZ9HmrhwqHjxT4up+HAQEKYJgFMkKEAl/PEnj2v3JRftu1hERFCJ
         03PZIkOGfgz1pqz4DVXwdZJzDoKLw4UAe6h1D93SAI5tCDezh4hkAz3gvGL0EkxD8Ky5
         fTzq7S3CYz8VjF7WkNKGEeBmcJK7AwUnV+h1urbrmynb2qCKeIOGuexDZkzWO5Gg+9Ho
         DVYuearG4I4tWO/ZNGYK/Hfe0PJExGdKVAdHDNQnztXEe3tFVCs3ZXWw7zyWztd7krVY
         9KKw==
X-Forwarded-Encrypted: i=1; AL+hErHPrYT51uZc/VuswF1S2tOO04aaUkMGl/0jrRrClwDU3hysva407IDYjoBJ5mTPE9xL1eglKWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHU20P8JQtXisnAJsGHu5rZsttyshO3+ihMSNjLdj5hfvY4BVm
	7TUfOPIzWQg5OPqVlclTIzN9MqHntSFHNJ/Lf1QB48hac7YS3gW/x/kylAhZWY08pxLnxEj/syo
	sSMuVWZnoM+5dfUao0GVJaupdAknkhJ4=
X-Gm-Gg: AZFdTZcdJjW4nltp3bAksbOLHYCM9p6cfKdKdGdo2UOt+et5r/9MTyzBKIy7gFU/IMw
	ejH/TBDYgMkKh+vIM4UUpQ2D7jTHSNpNOH5OYtOQFLcPx4eOBIS/H0kmKeTByQUTU23z0alBcBD
	353Q7isbKNNnWZhWALrd/rmebX2U3KpusnqT+2vQLNryZYt0cVjBydoLN9sj6vB2I8BYCbGIQ9S
	DeL2/gio4C9esZtSmw3vrnYXYeeWEewMJgPzgc6AqDnfwIkMP41UelH+bm+5UdrAqyxoycjiZP6
	XjI9S5vRw9E1gxG+oUCqq+XxStldoKjksgukIAKf19nF7qrOssPFQLhYLv4m835f8srO1u6tHpW
	Xx4Wv+Z+dVW0CqV7gNWFVmkz4PO8Kbq3l9bWchruBNu5H4V6AhO9oObMX+Y3ch5d1qmeojLg1Tk
	METuL0DJKQEHD2fFsLt7Nd1l2JZdgh9lafCOsa8bPHSq8OVWBRLP15JAbDm0F5PFCY038B9YqiJ
	FLZ6Kx/bpcdK/8MhR06s/N9d+idKrOMR0hGrncefWMQY6cUiao=
X-Received: by 2002:a05:6000:601:b0:4c1:62a7:175d with SMTP id
 ffacd0b85a97d-4e4e7eb378bmr5315937f8f.40.1797140612740; Sat, 12 Dec 2026
 21:43:32 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 05:43:31 +0000
From: azaalijani06@gmail.com
In-Reply-To: <willemb.76fe6f67aae4@google.com>
References: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
 <willemb.76fe6f67aae4@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 05:43:31 +0000
X-Gm-Features: Aa3M54oplCkJ8lOGn5_-lvyU8gMipRIyQvob88LZuIeZhKLXvqEIL3UWwil4RV8
Message-ID: <CAMr8Ngq__+=c9+HPY-juA0fNro4n7Ng3qjOavtT0D2+_hm9mZw@mail.gmail.com>
Subject: Re: [PATCH] net/sched: em_meta: reject out-of-range INT shift values
To: Willem de Bruijn <willemb@google.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, netdev@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Willem,

Thanks for the review.

On the identity question: yealux is the name I use consistently,
including on GitHub, and I intend to keep using the same name and
email address for future contributions. Would that qualify as a known
identity for the Signed-off-by, or is a more traditional name
required?

On `git send-email`: I did try it first, but I could not complete
Gmail SMTP authentication, as creating an App Password requires a
2-Step Verification step I do not currently have access to. The
original was therefore sent as single-part plain text with the patch
unwrapped. I can resend the same patch as `[PATCH net v2]` in plain
text so CI runs. Would that be acceptable, or is `git send-email`
itself required?

Thanks

On Sat, 12 Dec 2026 23:08:39 -0500, Willem de Bruijn <willemb@google.com> wrote:
> yealux wrote:
> > The meta ematch stores the shift values from the userspace-supplied
> > header without any validation. When a packet is classified,
> > meta_int_apply_extras() shifts an unsigned long by that value, so a
> > shift of 64 or more is undefined behaviour and triggers a UBSAN
> > shift-out-of-bounds splat.
> >
> > Reject such configurations in em_meta_change(): if either value is
> > of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
> > the invalid filter is never created. Reproduced with the syzbot C
> > reproducer: UBSAN splat before this change, clean run after.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
> > Cc: stable@vger.kernel.org
> > Signed-off-by: yealux <azaalijani06@gmail.com>
>
> Do you have a more traditional known identity, per
>
> https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin
>
> Also, please resend using git send-email (to avoid line wrapping) with an
> explicit [PATCH net] or [PATCH net-next] tag so CI runs.
>
> pw-bot: cr
>
