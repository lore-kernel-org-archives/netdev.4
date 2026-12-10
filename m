Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796865973;
	b=kMPybss2sSlq9H1sblo2UVY9qt4eY2ifD45sNLJI8vmUa+8B/QehZgQp2pA1SfNZvxuG
	 +9Df3cnK0V5JPnq51bRh6GWPICHhERevn6za+YhyIb5NGlBASmVSlHBs1D8iQprxWJWSs
	 N1HENLiBq8uak51OzlrOhrJIiTzlT6MQZsorccc4X6zg0M4K99z2BE7ZTs2zRe7JipxT6
	 9Ma/6DQjzHVBpkuJoLDvBttqyNmyH5uVIkkqLXRcowIaWFtldt+3h765kz15YAhiASZG4
	 QXFmIjXXvh5dFZebgtkUjWw1/91ar0y0jwTA/zNd+3lcTRDVwxwwxORCr18qHYGpWsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HaGMgBnvth6N6oiVcywxLH1R5ipbtPo5LP08LJDuDNg=;
	b=e+oD2JpFaQZOuELNJ7U5t/UeaxNbS2p2a7/O5t/xX50mUIsoIaYOJJjty/tDkjUFLTwA
	 fVDd4naKW0t3wcrrfT+LnGa6K1PqUuupZD/KL/YonFqulPRcE9IJ9VnzueuCGWDzW0S8H
	 RHdgAjTODb+e7xcdUpV6FY+NoMjJuySD5D8Wjqb7KYKzDm3IOk8glq66uhxZ3kJue5Aik
	 CSkCDVlF+VwrCYMEdhfB9AKk5l0JX2jv6Bd9B2cEt1KVrmN7pYRMip2fwOZbQIW3b91ql
	 CyH9uwFp9ZI0pW+I2RPGQwnFR4iH7K30ztlh814pKs5y4MFzwSC+T8bQ93lqUzesKdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aje0+c9b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DF6606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aje0+c9b
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso1665140e87.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:26:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796865971; cv=none;
        d=google.com; s=arc-20260327;
        b=de3xuKTj3SKlb2riYktlHl5tE+Ay13lzyPQnU/suKl+XX9WichgqWgKuGXQHoasuLL
         3hzJflj7CS1+HUz5LptHd19tZzH2/JxbU1L0BvQ5RtAchyg8D4ogJ8j/A+upWwF2LLs+
         k0QjuJDalBFlO3IF4elWLnARS4aE9ZWQec2C9TG7Jtlr1afJ9s4DBf1vQhmD0LQyjedY
         fQ6TDpRh8mzrvGpBHCdVAwnQqBVAyjsuMhB/kHrm+WFN5MD+XdZ1oi6dYTmHS6oC1ccl
         kzdhFE7hNyeTFhn6zfsH3k9qdw40qwnatij0ynRRXAFH8rWaJR9T3H6NkF5bTmFpO80F
         5HoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HaGMgBnvth6N6oiVcywxLH1R5ipbtPo5LP08LJDuDNg=;
        fh=uC1V69HWV1ptk4V060vEkwJdwhkfIk97ONzsvpNI/8w=;
        b=c3OgLsQRs+oEyMX0JTn+EEEGtzcYcsWl9aWOId9+DABFXtnfalId21BM4xrKccK2MY
         Xe0dw7oM9Z+Kwd0g5ZbTCN35+kFB990+BDftZFGgMgniQVYT8MR/Ph13kmv+tZTmHgsC
         5RKQyam8WWo81LfXfQKtlCoXIDqtUuKL/+8GLTaLjpzAiUp4rMZHaH8ExqjUjQljUbUp
         YQoOLGDQTLN3WeKnIElHZhos/igYL0+7J4ONH/pgj8ZstBJr9PeHW3PscyzwKGks3gP1
         A+wk4KdWchv4sNq8ifyV+g+EPeA0o6sSpoTBZjNJ8DBLFOdnueEWdtcv9iwOaao6dnGb
         elAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796865971; x=1797470771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HaGMgBnvth6N6oiVcywxLH1R5ipbtPo5LP08LJDuDNg=;
        b=aje0+c9bao9bkgZbPTUwT5RUhWswSJUNmw8p8I3o312ba5anFlK2aaiGL61ekdHF9P
         TK5N3eflMrRR6UvzPrDvQpWg2Jy945cxr+GrFGBKB7/fgQxB68GtPQwEeyloTIL6HdII
         xUO3DE3RaJL62EPfBeEzBc2e1K7y4MnP8kDqvQ1SX1yRK5o6lZCgeGG0cRICybb3Bi4K
         /PiPxjuYauEEsWwkBgrKli32OGmXQt3FA/jRK8bBfieoDCyp45oEpCd2cchXcWkmnAIT
         2jsb4UWyx1PVQ+WMzGbEx4F3KsN5iK8GIXu1PADnhWJ4xYAzFvj41cl8eqR4zIxvD2Kz
         Vd0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796865971; x=1797470771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaGMgBnvth6N6oiVcywxLH1R5ipbtPo5LP08LJDuDNg=;
        b=B4rRLFm+zF1qk0sGBoC3XZzDi3QU+2zJ274py+xbDlf2KkTXdzQq1UjYZmPx4wogdy
         /Kw3UZN4ldgthZmqTjf6VtF81aYUV/iCNux2O0kjfn4uXke0zjP6GM6K9sHaBsS9pEfN
         gzysVf6TaLsJHai7iaPCDc7/m4xSConHEQDUQ75nel/Ck2Wj/l/QDNcNUMoJewh2fgHl
         mH6eWPvAX7uXHsySlQ35WXYDFGKIC8NEplWriYaK+Ns3UKPhwrLtaD4MY/tmR5DbmvAo
         VzoX/7Awk5ObM/Tlu098MMLmCEukpNHlqF15nCPwLQvJkc7A6IflPefGRNGMCS17C8tR
         ad1w==
X-Forwarded-Encrypted: i=1; AL+hErFxuRdnDdXsqWf+FjFA/nzZW1DkzoJCm6Sp9ITqYyN7nkEyG7xztBNVxX1p9dLsAexW+uJDD0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH69vy9WrmQa5IqECBB5ws8GxNaje08mo9wEEGwmIk11SpgcS9M
	/j/yA5HdxuZYCj+7y4K51bpI/ug7+sDyyukJGnnEswZvJZTPA//NoixBek/XxucGGYsXtG7EGC1
	0j7YXNiyAC7MSlt6hOX52z3PZHJaQFQI=
X-Gm-Gg: AZFdTZcipb96tcJZlTVXIxgUcKHwQtoJbibT6LEiTvJZGCyuAcLypOu6d6NG76S6iv1
	kowAp6zadLnOCd6dE8hBa5u1P+eryrsFlM65yP5IRjwwjnSv3vU9UpfpHqkM/LOs9nYloqO+KbH
	agegcuyxAb5JfYOsA18rfJIpTsUURccfsh+Wq2ZuJ+rMcBK8DIYWmRkV9LA8boMLXiF9RYK6P2R
	TitmZ87+hbCA1+BNu+FW46Qi1msJCcvJKjjJXERgzfY3zwBhiio4wmoeOOMmFjjhocM4ar5QNU0
	dKLC0lDdsXwB9SHj28rK+MxDsgU4WGXZnJQi3MBkUpmsfKOKYuGyirLfO1GazvBs200W1c57gc8
	kdm171Z8xKG/CZ3yjg0Ns3h+ez9Ujqj+RgACl6g==
X-Received: by 2002:a05:6512:3e16:b0:5c3:b245:7ac9 with SMTP id
 2adb3069b0e04-5c3b4a6ce89mr1188619e87.3.1796865971042; Wed, 09 Dec 2026
 17:26:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210010713.56011-1-rlaguswns901@gmail.com> <179686511874.3307.10508664770656305072@kernel.org>
In-Reply-To: <179686511874.3307.10508664770656305072@kernel.org>
From: =?UTF-8?B?6rmA7ZiE7KSA?= <rlaguswns901@gmail.com>
Date: Thu, 10 Dec 2026 10:25:59 +0900
X-Gm-Features: Aa3M54qhiwsLaBkhWhS1aN2WMgdpbdm2QOVtoU59kjef_Rdxf9a0gf0n0nAFbDE
Message-ID: <CABuxg+gKwcVT-L5p5D4+exmhRS5+eN1b_VejcegRNpU_rzshCA@mail.gmail.com>
Subject: Re: [PATCH net] net: mctp: propagate local route creation errors
To: netdev-bot+sinfo@kernel.org
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

HI

I found the issue with help from an LLM during a code review.
I verified that mctp_rtm_newaddr() ignored the return value of
mctp_route_add_local(),
then reproduced the issue in QEMU by injecting -ENOMEM during local
route allocation.

Thanks,
HyunJun Kim


2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 10:12,=
 <netdev-bot+sinfo@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
