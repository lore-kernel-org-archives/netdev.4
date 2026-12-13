Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126531;
	b=cX+965UbYCor1RbCRfa7q36nWZATbA+A8sKVkH3FrEEUqb3kA4Umow/vhRWbDjOXFeZM
	 6K7klgMw+s6j28YmscUlam2D+k8Uu3Wf9WsHXRNIHVuPxbv1FYoUPyclLHYLvXb/9scbk
	 CFCSyOUK3E1enWbjUp8VEsYSL0WEnHfecdTx9zuZTXPQaWs93ovEAKEa3x8B8LHwVZlH8
	 DUlnbMDttRHkFFW5bv5led3jAT+Ty+FySzEJ42sNCSILE8KCnP3JhPhJvdIul+E1moFfh
	 voM6JGHYRbJDbK28+8P0MEZ0S1TB9cN10IHINMdVvsvJJwcV/rN4NBznzu6l2WHB+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nT0QbpVi8qVln10VKzS0Y0hA3Xc6g9hihJ3Leab147s=;
	b=f7YYb9HMIZ8TTRaDYLRohuJo6ecLRtAUIrjwnFnE5mwS7Z0BaiVG6vdugBLzHPRsEklr
	 LuWaj13tT7F2f3M4S//cNHGAvUc0rP9YOuMmnAI7uPjgN1nJ0vbmXcUmFe82YYS2+SY1F
	 LAVjZof13+wiN9esT2ROYFOo35jHbCIq1tdN3bu8GLwSScUA/qAcl7bCYUgGj/99JlFc0
	 KAECMHqFrF8E9cKOfwL1MKrpCpYbDPmrZ3VxjoWT+R1JJCEAsnFN6M5yKKZ1KFZat1dDc
	 xwJaEpXbtSR0Wf9Lah1zRCdEfTTI57B6ModEevDW9T6u78HmYbPA57VGogTqkUlM1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcWd7tfh;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515A5606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 515A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcWd7tfh
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so647785eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126530; x=1797731330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nT0QbpVi8qVln10VKzS0Y0hA3Xc6g9hihJ3Leab147s=;
        b=gcWd7tfhj6aNhBAT97jOI5NX4APtNdUlk1/iqYSaDAvbHjNGhypqSKtyyqxKZtgEnH
         8v5D7U5onNRfM0kCS05X+mptNiptLW9aLPcHN9s3OET+EpMV/nfB6bAx9s08b88d3qsW
         OxbUgVdeT0A7aL+JXGgtKRM5cLtadp8lYA5fOZF8jNxr6b/UHe1Sq/VckXxZriF1t4o1
         TyqHvpwA+TsxhOG9tNgW4x+nft3D1e9ZC/T0P57DvSBdFQjrSJxg8ZVVH+KdhPCC4HbS
         sAvtN+jlk4QOobBdc5WFz1ldNesbmRLUTyde5IWoraF7WU81DmTEpNtcbMjWzx7LKq/N
         x9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126530; x=1797731330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nT0QbpVi8qVln10VKzS0Y0hA3Xc6g9hihJ3Leab147s=;
        b=quaKxpHokCBAAVkCp3Cpr+cmPCzFkXPWpd43QJCpJz3FFrk5AIDli2APWVTRs/cnt0
         aXivlaZ04habXziqBqkm91vIgiWYmuPFgDq/P/2bNGs9OnFFNjnxXmElUcB0/Egzi7oA
         vyT7K7ssLq/5lFFN5YZjWGUermduj36vr9Nw+eGwU26XyciFiyDLu2cJaSI0e1PvxlJf
         0DSuBMUJ5iXTpPwU1sjU+GRtIhFrJj239pFkL3925F2hngwQm8CydmPEfcHeBG32AASv
         GVsgnUZknmCSsjfC6Zqc7Qrf3JVYVsUDabo/PYp5SMiBj7e9ceeK4/zwVw+fhgQfU8ew
         hFIA==
X-Forwarded-Encrypted: i=1; AL+hErGCTwHpRk6R7Mh9ITeTPyE3VcwiMgZKF1pq8+oauc840+B27+/MnapmqMDQdIsdLBrngHrO90M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv3G3OXS4l5o5YYdVgtjTSd07oSiA5Nm3eZxyAIZG65zvQlJr3
	LSJ3iRvmLxoT4OeQ63WV81q3KnffWJyQLZGb56AaPNGfMsVZu9yyv9iT
X-Gm-Gg: AZFdTZfuWlsbNZUJQ9DLaw5GafkmBK1e5F7vQF/li/vjJLWk0bioW/z8hslmJnPIsHi
	6ZtgSARhXgJi42vQIu13petGXx92cQS5NlIlDj0C0hSTwD0fvymZF08g4G14JhLOLzWOdv2o33C
	6nxZDy3jgXWKH930+ipEPD8aUSHXqwdX8dNfrePY27hdSz63MzAYlNrKBd6zgI7ilypgoS90nq8
	c54rJI7oIrqQU7HmK6lxFrU5FhyRrfRzSDhtag+VFIb6+FObxp6Na9nqY02CoybV+tqC2j2o8hm
	aH+ZNB3oEfS80t8l80bGnuAQagqL3VhEFMMhAAwOVj1xNNL7nPZLezNEdhOgVkljE5K+vKRK7QQ
	LCS7xo9ndWKaN0E/9QTJowZbQrm5BQY7gz0GETGVCk7u6vNJmC+pr/+8xz0sGvf2B+MZtR9chG5
	ls5tJ5l4OwvxDoRPnnuLIVzFyzw0n7vx2/Ok4+lITLymzzzfdmE3YqvV+xaEEMMCxW75ARB/FxE
	Q0meUqThfzTswmPIjpQqJqKSI43zIMFtdL7J6oeQiXidrlJBKPa+z9VVtxpvafygJoCMnT/RgYU
	uiMQ3oUH4pkFcnWoYc/cUkZir39bQq/wKq26s57GY++TqZ49gEfL4SGbT2Til+bQSreHywsRz2g
	HAIn95a8Q8sglgH3BquZ7M1M4A945gVX9A+m8kTj2zCnIpVV++g9XsEov0ui0kjaydZYk7uP86a
	W4qd2cE30hwFU=
X-Received: by 2002:a05:7300:6ca7:b0:386:a70b:75dc with SMTP id 5a478bee46e88-389fc92113bmr2357427eec.11.1797126530289;
        Sat, 12 Dec 2026 17:48:50 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm14105695eec.28.2026.12.12.17.48.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:48:50 -0800 (PST)
Message-ID: <949713dc-1f96-4992-9db2-c89e6d756911@gmail.com>
Date: Sat, 12 Dec 2026 17:48:49 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: atlantic: receive dies after RX buffer allocation failures
To: =?UTF-8?Q?Timoth=C3=A9e_Girard?= <contact@kohiblock.com>,
 Sukhdeep Singh <sukhdeeps@marvell.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Tim Richardson <tim@growthpath.com.au>, netdev@vger.kernel.org
References: <atlantic-rx-report.1796871468.contact@kohiblock.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <atlantic-rx-report.1796871468.contact@kohiblock.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi, Timothée,

On 12/11/26 12:29, Timothée Girard wrote:
> The steps to reproduce are not in this message: security-bugs.rst asks
> never to share publicly the reproducer of a bug found with AI
> assistance. The injection change and the steps to reproduce go to the
> driver maintainer in a separate message; other maintainers can ask me
> privately for them and for the full test script.

I think this only applies to security bugs. Feel free to share them.

Ethan
