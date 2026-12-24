Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105562;
	b=vBfQS07vo9xBrfE9YPj2GQkQ6jop0vEwfrMG5H9/q6iytHpz3eooNtPQ863wwd7ac9/E
	 iAH/+zJ3y4hXSu3yj2AWlMtJ36nwEBytX2EIVO5zdBTq+H3IV2BqIEQPlbxwK6KAsl52n
	 G4WiKo2NqynwDTn24SCceL+1pXb1QMjN3xkCVQFEG+wG3qHaGgZYiKk1A7TLZLDjUhUID
	 1Ts9yJ8GJNONyRCoBPcLuCAO5jo/SmDq8SQjup/v81wOmgh+doBSsffl9gSKAmhylv861
	 aohEz7YPs08uCk+aKqkDX79Pi9EtXYTFMtqn1gcsyogEv8Tw/6IOAQaXQHY3ePGot6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
	b=sTQnCRDquEGKsnpjyZE5QFsaDP3rWIQiXLtpJb7h5VbTOifgOvuh9CWzROu52uXF4LAn
	 1w8i/O+blkw8JPrIp8zP1ITaezhLQp7amRAKhDwndkrnlOkPXkjDHkJquTisnxYPpXGF7
	 Sx5d9NPXkLV1XTNR8si/7WaZNtPi3YXaKdskKqyHBjxiFW11vb/9ANvCJnI9UeTZrUY3A
	 OXk1Le5w+ZdhVnA9UPAJxQWmYYSrFhD3EMROLg7yau/nutjYJhcdf9gAO7w694AemZ493
	 sY/jVaDPQFd6MZIXpnrWcZYLvSDNqiMANT3kUyj4oJREW+1Dg60qXOrzimmD80RVIhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBzbWbDq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41C6606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBzbWbDq
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7d5547177so23352307b3.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:46:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105561; cv=none;
        d=google.com; s=arc-20260327;
        b=WVEqu3Vs8eSgEnrcHPD81Ut3CqV6qTFbhmsexYH0EDWxCcq6lZvx/rrwzbX2zSYXYK
         sV61C2IXzvtJVDl83MnWZcINh7mGg/4dnCX6UHF3ZvhIoTl/5wiW57/971zeGWvFKfXb
         aZfG1L6zZxfTKc5IuEiHmKRxD/+UkNEia695A/RMp1qx+oLH00hzBRDsbxviux1L/v3T
         QTOSc+9orMcVDUvJhEaUBqJEGQSqnglK70ACp2++zAIQ8H48fNlfyU6mHSjX2aPESbNn
         aRsEOrGQp715hh5nJcSqb7TTn34si1+M3aKC7YhIDdbV7Jaho+GPhWVw6Y3WIspnEIiN
         zWZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        fh=gskd7f4PMTShvy/MMs3ZKOQRt5NESyxmELY4EsGQL8I=;
        b=g2djjKBfYJuIh+ANWdXI6Z9JXqP6aCbFlXmqT7Og7lLeYnAXrJlgnxEWezY3CBeA4e
         wstbUSuGLbZdHl2PqgX9JBoCkm1vsbeHBa+YHBZKgwrK+7NbDBzIiBQmwc7y8ojw9Ukk
         xgzrK0Ogp6FS9a8FwZRsQ0hxLgC/a71gTaRVQSMCgDzVnoK//rpPTCc+Ja8M7YoJ55Go
         IHRkJVSlRs1qaDS7xomNfsjOFwM7PvUN7/4Y5Q/C/ICrcij4Qikz+aXwmZrC2A84drPD
         8mtx6hBty3DJxR5WcOYtfniqHArBT9YqPX3IsO2GmYEgGfOc40Fb9QPZPigtpiGWT0Eg
         IF+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105561; x=1798710361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        b=dBzbWbDqPZPQtnnG2tBsm/y1FBUcc73hsOzyi66rvY5VF/BpOCOuaLvZVrdcm07Mik
         AuyvbIqeJeitdU+9Czn+Z6eJUFGFCetLm3IRMdDvjCU3tB2hCcskdsoezjvc6hDLRYX3
         TEEln3Qq4f4Gjetf3/z5o84dYnHTHP9jNqDmsC8SdwG+OddQ+GUBNijA8QdNjt2a/sat
         F7S9YqPgAPhv9yI+yDBZqIGFNPzOwd4XpcZDsphD80Jh6vn2x4FU6Voj/U1NA4FkBLLj
         Ynb1ZOvckcr2YT6Z07s3gnYcVOM41xCbR1CucieBxFaYT3p4BYjWxe49SxC7KvMSrSGv
         YwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105561; x=1798710361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        b=w0vvxiXLYXME/T8mhSQGAABda9lomuTEbL/SrxPhPovwnfsCUSl54TKBWnZpUUN7Vx
         N2CBvoq+FYG0dHT6WcG2OrnrnS7RMhDG546ZNQgf2EMU34kJ/HwEaoqVm28HGLUQEKzD
         oRoLjs/LFcchChkEhp6hiaK2h2SQvokkiYcxzkuDEkDLBJ4+bg9PGv5bnv4Ow2E2Bap4
         LX+4633RSvGIwTqCv23t2s6ij83buinOVMdlqrvFBurpNtzRwpiwxJ2mpLiuXPilyxbE
         kjrWWKbeTio29yjdczupoBKu/crwSesM0bJL9+tugXGAFeldA0hii/O4p1frdYcmBhL5
         KlmQ==
X-Forwarded-Encrypted: i=1; AL+hErEvY7dRV4I+9ktl5jpAv/W8auFweEjmLswn+GMNBBCSgJ6HSwI79JcshwIZOJhbWY6+8+Ndv40=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmYvPX9r4bM2gXq1aIhMHNpJ6QLTpckvlWYz27EAHPLn8BKcLh
	iZhXystcKfam6MCcGQa6dg9EH4jF9pueHBy3U4m2HAmVHPGzpJ8s1J7J1n6t3TaHKgoK2XeURd8
	1bLbm71C/SNALTXthrLfyF8Z/Un5+f+4=
X-Gm-Gg: AZFdTZeF1785nXXmpKHgWp+lMwfdaUhVjbWN66XyH2qbROSm2eExCJLGmA1fSC6KpH5
	GDAtPHpplCOJ6NXXieQEbmgvUrNkW7QFcM2RPYwuHyW9UsfKrnUxJbSTbF/ezcelUTbdBZTEXn5
	EGOXOnw3kAea3U29DwcQQeWN2drZnQn/PyjXrWsv7AR9EW7KdksmbGlrvCQ8PScoPPfxNleTOqg
	UJQlhLTYpgaTVwdwrf2xuMXrAZ1GsArV8Nw6jx+qB1vmmqmxjIDaDEWfW8hfcNMfbnlY55GIOsr
	A1gguzFQ4Xo/wj489bnxsm+HeQFnsBmpRvxYcCYvLNqoTIYNwKE7mLtIF2E6UnbfR1XKPMxXwoL
	wnkQaZbDMGyMwOwK4s6h9xYK2R5TccFoNWL0WRAmF2m1WPwbZvBGiO3d74K2QF9lURYYMTF3R5E
	+qmTW4kkotb5xp4CE=
X-Received: by 2002:a05:690c:fd0:b0:8b4:c989:d936 with SMTP id
 00721157ae682-8b91936b817mr25643397b3.63.1798105560806; Thu, 24 Dec 2026
 01:46:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223191903.2113888-3-bestswngs@gmail.com> <179805383129.3287.10813347224467306489@kernel.org>
In-Reply-To: <179805383129.3287.10813347224467306489@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 17:45:25 +0800
X-Gm-Features: Aa3M54qI2Tmu-mT6WUpismV6sMiYNQ7ob9nRtxXTc4elCnqtSmV3I9aRElR_cjk
Message-ID: <CANgPUi1+WEn4HhM+52=zXCjOaE4u0hcXe=gWXW9vpajA4f6Ndg@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
To: netdev-bot+sinfo@kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+b3e1928dd33a1bd6@bugs.sh, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 3:23=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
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
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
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


Hi,

The issue was actually triggered and resulted in a crash, rather than
being only theoretical. The crash log was included in the v1 patch:

https://lore.kernel.org/netdev/20261011041436.1424222-2-bestswngs@gmail.com=
/

It was omitted from v2. If the maintainers or reviewers would like to
reproduce the issue, I can also provide the reproduction script.

Thanks,
Weiming
