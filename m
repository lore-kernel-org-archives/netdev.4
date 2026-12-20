Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751530;
	b=ON3y51939b8dAMM+5Ba4VGmdCE+VruewQeKt2TupQNoZi6/MNWrj+EfHa64rnIv20hJ9
	 0lA5SGf8jDl5iLLNByhdXCyR1eHT/qEo3strGJ56G7YezvyflGUSA6Vl7wSuHLk2OkGt2
	 unFpW+ilfxHRzUgeRzkEX5uoT0uBxvFv6lQLHzmkBZ7G+JgfZca5wp98ZKRYa77oxIg1z
	 UQbjVZBWIxQBdGJE2Yj4qT4vCNi6AbJoa4ItGehf2b5FW23NHlYbxjIvSlctkwUS/0Hi0
	 yoW9eyw3G4+GfZrn+DQZgV2nWYUNeb6d3ZCfBNdh8HkWgA7MS5//AmclHNiZnd9dh7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
	b=x4qVNlAGcoUUgLeo8yW+XZkATW5lLQUkMbYJQXXNyacONGw31zT4osWNa2yAuPb5DqJ3
	 acBsHk14P5kneOPS++xOJ1oQw6xkh2EDbG3OX4QhuI373J0a19749DXMLCddlrA/F2ED0
	 7b9KgIo8M5MIiqgVYOAtIVC3dA3ek2GlHTzPlt06wkoRpKRJ05iuE90gRaZ60Am20JTaR
	 xBFdZcDKQa2sGKK/eF14r+JMsNY34Olu/18Th3qNOgTLbt27KBeZU1uZgyspauaL6tYK0
	 yIyeMuGy5E1meTc4b6qTL0dGVTVZBU4L81fRGQRPbaGCIk9VfXJ49qHb2F5eLS++L4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12022606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 07:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12022606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7994427b3.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751529; cv=none;
        d=google.com; s=arc-20260327;
        b=q24+x7ghQu3WNSkrxhXNixPPeBkSCPiCuiJUMeq9gQTsmimRVRlI/eW/kS0YOuinag
         fvyTPJUlsGrrx6mCA0xjNM7kbu+LnK4UsQ6MkrzlBpnQUTmsh2Gz5SsIDW1+50lYLv/R
         zTrj09cgCitCnrO/nI1Hm5Ehhsknr9FeY3h2kln6QSpRApCBME3F1nhUZOSjjo619klT
         QKuOqKjdHdXH3/C8T6xN6uePI7XEOG014+CgkKAZ60rBulmyDye8cdaoHmJRBWcPwGYD
         SOR4+HjunzOTu+sj9CDD2d5ablLuuTHxVdSdtRasvuZ8NWUCABZjANSDzqJqA7x0+ky2
         m6JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        fh=FgiDldNUkPXcEOs6JBOcJzvtmmooqS5oIjceHtrZkIw=;
        b=q2cayjdYIkjth/X09UhBeu60fPRmdKSP5Qfko9uBVPntvLVVoey8dAdmpIKafEZVT4
         NXQQDXbmGYXTD7B8JoUASHtchZyKAISJ0T+p7XG+rh0ls+H01GqfsUcjUAlYi45+PtzD
         2PlVQs/RYmmT4VBtPr5bS83SGrdD9mHds3WHJ5toEVfNXu6kWInctdhfQfgh9mtClcJC
         /Q1rLx7i8o6WP05ggAb+gM7saPjZrStkIZC5ruDYmGQmuzv4FOSn4AMuA4udMbE+5pKu
         +AeT1ijggc9wmM/Ek5TBONoQxkvWpV7KAWh8Iyy6V1UgJ3/A1BjmtN9scoVNu+W3DaKa
         t+Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751529; x=1798356329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=eSTqkycvMIDmmueXn+OtIaMRz8Lpqp6XcK+uwFLrK0/JDzcniBp8egmLLaVQN9OrBs
         UjQuN5lZPdFEO5/UXaW61vL5DV4zqMXHjYaTTozA+XOBYChBhMb3VpYb6ge+Gk5XGmBO
         XYdpUYo3z8PGWJAXvbx7mWwpHuzHOLvZGRVMCPoyRkN16stpRtfYruYq6wf+RYuh1EBj
         omiJTVqTYoud1udkadfX9GyT+mES0ayy2UKYtZwUjAIM9Rf6K5tjqbX2sU8HrarY+xX4
         muC61RP7PPSuTsCkM7t3ljf001wuSccFqvjAa/qbKO4hliVLq1XuozqoZn+N4k9E5ZME
         gRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751529; x=1798356329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=1LpQwErRiAGA4rlRVDPm/eRPGUHwxjiIN3m6qbqY8IGPvCfSVakJbHs+miJ0npUB8K
         wFE5igjsc7G6ykOdEOJHhkgtUTOnulZ1KOr7qyjHuJNvrW8e3raYxuRKUQSOI2Vh9TgO
         U2//TrFVqg+/kDLYXDZl6jMZ0hJFYsTDELJyll70tnxC2xm1uqGEJOdD+TwV/V4Bvk5u
         h/tceJpffoVRePeRuaGDdmCVT1rfkiPRuiKeC3tESS8vam9cGIXZ+t8mTOYa7nfu43tV
         lzbhzapLGrnbJ1t9cAGqu8xEFmiZ2lZmNUFSzpRIiwTjtUVV9y3nYkb/3Bc0O6VHT/sI
         Pk5Q==
X-Forwarded-Encrypted: i=1; AL+hErEZJH9nuMvG9/20VnCMSOhhBR4KEvhSWMO8LHjRUEi0fPwK3ebevcrGHFryuoDYHMMjBf/8vhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBSt1uAWJWuhL7WbYuYiccxJjfT7OBHlJqIVguhvVvcobaVqfU
	naNbIZgsHa/q2pgwsV6IoiXJ423W6Wl62o00AGxtUsH+9JhzJP9htENMBufzUynYn6QWpLiUWzZ
	tTn4+uamI6S04Pe0t8J9IOM4WV8WrNLY=
X-Gm-Gg: AZFdTZcpt4V/sQqVIiFWPvAYv0Ku+d3OxIaiPTQ1OzNFQjjL/aghogc2hYhhkTaJW9P
	KN77d/2JaHsF3lF7H8gBhq8PEz+B4BBF4pTI+LuZRT3tQDWz7+BYEWL3yTS2Liowlv0JgLjiNSn
	IaSPeGNSPRpv8k2HkWxGyG42BC+uRdeSlqozZFrN840tiwT71/NC2oKI7mY9cIWh10jv88gH2V/
	X9GU77fe8GQeAVTLLOMiJaM41KEdrf3OFnkKNke+AAHn7u7+D2he25X2aLc1iv1WyuIcOshxpd8
	f/IoXE5i2ewfCGo0cx1KHXJSvD7qqAYVUzbp27zyOL7FZAKV/AmjgFA4WcfnoI31c8/2ek7uZ6+
	WT5B+BjxU1lsYxsx5NJNYXJQSqYr9wMj39Ot6q3tCY7RiRNWCAkQXjdzuIRDBBrnMH+YUTPzdzW
	AgZWGz
X-Received: by 2002:a05:690c:38a:b0:8b4:f787:a127 with SMTP id
 00721157ae682-8b8e34022b4mr12491477b3.69.1797751529207; Sat, 19 Dec 2026
 23:25:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
 <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
In-Reply-To: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:15 +0800
X-Gm-Features: Aa3M54rOKk-qOQGvzDQiDaQ5KsVxjj-FqkAsufEQzboQooobRfi4R0AqjCJRZR8
Message-ID: <CAAwbnpecFrxY=o_kNURJ-nJnVoRLm8zQqGuOz4cTR7n0KuPcTw@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wro=
te:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
