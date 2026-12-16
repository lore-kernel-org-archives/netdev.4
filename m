Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413848;
	b=UVGOFY3PvV4C6b9I+cAQXTkGdadSKQned1U0+7WYRp71q/h46lPeX4/6H05ymFB/SxFG
	 ao552do4EBki0KH1FaCTXKbRpwGyJ8DsPD0wEnLyGohOJdtYeUKq4CWmuJwp4FsOtg4rK
	 e8dsH1JR68UWHM9VUgX5gHMgj3Xuh4+5onh4qlm7I9dNCdTY003x4lFdA304ELCg1hIEI
	 xlB1yWLIGa16ZM8TwR78FNGMD6dopRMBGS57PE15dooaw//cRpY7m8H/Nzg8L+ZPoVRyS
	 I/XpKFlSAwUPs+inlb+ul6nSdN9+XEKrXj20AGGz0+hbNo7LPxHlRW1LgLnQiCRuRrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
	b=fsNUdg4piz+upIV4QnPs8vmLj1QLpQaZ5f1i2HMe5EVkBL7rTj1J2gI2g0gG+9i34r8k
	 w1eGxCHYsynQMsAqJ21imXc97Rnm7RD2U3+GZHIf/KAUGI3D91GdUnnTgYuXmwnRoYG2C
	 3ra5Wq6zm1lEmnpl8CFpXUapw1m7Mn5wYyydHKpfiTACLI6/ixTaYDmeSwSR+5nxDm2mD
	 t2G/i3o/W/jYV99bxrV+dGlquXGIn9OReFPd9aOWYu50c47a4GtTq6z/boxSy4ikiU13Q
	 IklgtYJwW+7dKi//S9R3o6Ze6UYdBif9Pt8tMpF6meRIIRBPY4ieYCNN0FNqt3YliSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z20lqWm6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296C3606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z20lqWm6
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f146d5607aso49815ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:37:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413847; cv=none;
        d=google.com; s=arc-20260327;
        b=KOGNrfuMrdZmPvEh+XZh20vaw1eRuJmshtJofsGUzzTtvmjYzgKUfFwdw6b3jpC3jp
         r6Yt5A9lkSTTQqFtu1cKorDN18ng7rV4R6F8BfZ7H9lM+AbD4DloZNpRfIinv0hYP4mO
         hRB0Ms3MmvoVCrkC9a2lY+9gaqryN0KSONlIF12SsWuqKIpAw9V4QEpWRQgjcWrBVA63
         /hS8LNvSmByQV0XW7K2027jb2QCnoAaahfLc7AlXEZUDOgLWtolflXVIGwJOvn5FtrK4
         DSAYTZYz13SAOBpDklcqZ1onc2WlOW117hXtXVNdQoaNEobDcKaJ8A4cbtW2I8y6wbWN
         YOXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        fh=v76bMfhMVuA9zUOLl5PM/3pfutQE3dda68phL8bjajU=;
        b=XxnisXe8xAn986nc06tkyCEOaOat69jXm1J9kVQvt9NI1PdJjubEEhxPVSSrmmI5yE
         eG+VZbfBjn6Unyxh4mvNoIXiFgXjuIJmRteIvu5xo+SA0tH9z10+xjpCtFPlqBbg1ug/
         IoNpTt3NFyhDN5pK4PqkdBA6Aqt5QSDFLfvo6YYcIoRHlBDWZ2AS0r9OiR40c66s+Qq9
         HIg9+TZPdtgMIeRdIuuS1s0m2+Yy4Y8lYzF25l1BHEV4eceoLJL0qg/iNe9UY/uoG7tx
         +BCUDNPyCa00xTk+fN5dZxA+ROSX/0pOyFxFjBR6/WZw12SEzBwEOpt0L6YgEhty6urp
         Bu8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797413847; x=1798018647; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        b=Z20lqWm60uOgcwEoUSHFg+twcVXmxrTkN3ur1oir22enVnst3sEg23duTHzK2wcdO0
         MZ2GL7WNtkSMFBIWH1/d2KCDCODL8nD9vEGow+xs+q1z5YnNjY6g0bRGNXeKBl4+CQIK
         4YWnAu/fszWtTtR0PFA1Ue1eD4xql+ThkcV92ebiM/0UHWscLMcZI6+HWBAjPIpNp7b8
         XX+WRPUQoWYx/wPCa/EJhVn/lCVmE+yI5XyugNtIASm5ozZm0yzf1YmFGQ8vHNDRO2NV
         pOswTzvWdlJtLNKdWR25a3VBoPwPbv7x/0EBlCo8b7s5SzHY807nZhujcrkJa96jdQvh
         ZmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413847; x=1798018647;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        b=l6lrIM1cLNsJd/B+TCvp7fJXf0rIQF1oa9ETaFP67BIk4BoIYoXRfpJt8eN7QYDCJY
         B7cXkIfx4xVU2y/Awj1b+77DQQYXoCP4IdJ/5oiqYhjtam7Dm92LW+6NHkZZzvJRr3TE
         Xayq/UUyuMVppP186JsjRc1z8co2L0T24AO+z68/DV4IpfK7ygH0PVr0wxchcPn66tp+
         tYipw4zKIQpVZUEiNgbKyC485VPgIecO5Qb+iBUuIN1QXK76mMCJJAAYZxo0k8o3mXzT
         UFmIyBGbqanyLK4w9mDHFNqfCD6nQF9NfcOa2lpHvC1vX/1XaYsnoTd6MnV7404GwxQE
         QXDg==
X-Forwarded-Encrypted: i=1; AL+hErE4z4GDIWFH4aWsTP73ChZ7PIyCnbr9fLVxp+ERISflobsZTVRg4Lct3sk9ef5rPKHibyA0E6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHtWcB11PHGIxPgcIICw6A4mJJvJ7UhVjLR7V3xFXSQ9/+GxRw
	EedY1VbYSO8m1xRk2wTyLnAinue6LUBMyPYyaaMzEWOI0shk/KbqAPVqL9p9Cb4HiEPGQ0zmXWy
	8qmpO21bBn+5Q/PI/7+kxzKrvPxbrmq7zfAZv92TH
X-Gm-Gg: AZFdTZeaHnss/A9yLIpDetNoH9po9mvKYMVB7JBi6S3sNEJWkqPl/0m0jjBrO10FTwL
	JPXbCjv2X1g4jlcQOdL8odkyovTKA+ePSV6e+qp9rI4ZpN4TrDBJ3CXCv4EP+alpvQnVYUeW45I
	9l6d80b26GU7Ybmk99a8pjMRhqb+hxrwnMROpg4oL3nm4BoXiIcLsKmphus9O6iz4NWd3bwZxum
	c1NCDgfk5AiL9uRji7WI+0ZGkUrgFjnraIx52g2qzMlNfI0C7gYucBFhCTnmLyqDbxwGeYhIp4Z
	16NNKbD5C6JF4z7CHMRiHFnSVkaRQhnG5MzPSINJFfQFpM4e7LGKKpEzsAjeGX9fybPT/7neb52
	BJVaGC12fDSZuGy7hbiDdTFfxPdibMOZJ43tQxAEjv9QgGL3lFVk6KFwFjIm1g2B9d5W6DWJZlo
	PatomwMIOLTIb61+fc
X-Received: by 2002:a17:902:dad1:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f51ec7cbe1mr2564105ad.6.1797413846848; Wed, 16 Dec 2026
 01:37:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-5-stani@google.com>
 <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
In-Reply-To: <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:37:15 -0500
X-Gm-Features: Aa3M54qdrcR8i7KeU2vccoy4ciDEfSS34hBqPhTNglaJy2neWQyxRJACj8HWPR4
Message-ID: <CAMGmCKfFhi9jfuKeuKW2YK-3HKHqb9WGss=srOUz7wc0AGmzWA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 04/15] idpf: psp: add psp offload initialization
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 12:34 PM EST, Daniel Zahka wrote:
> On Tue Nov 17, 2026 at 9:55 AM EST, Stan Iliev wrote:
>> +static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
>> +       struct netlink_ext_ack *extack)
>> +{
>> + return 0;
>
> this is supposed to enable/disable PSP Rx on the device. It should
> probably either do something or have a TODO or comment explaining that
> the HW doesn't support disabling parsing packets as PSP.

Right, the CP has no command to enable or disable the PSP RX processing:
the device decrypts the PSP packets whatever the configuration. The RX
datapath (part 2, not posted yet) applies psp-versions-ena in software
instead: it drops and counts the decrypted packets while no version is
enabled, so they are never delivered as plain UDP. v2 will say so in a
comment here.

Thanks,
Stan
