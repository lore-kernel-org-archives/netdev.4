Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611678;
	b=UNM4/F4FM+7XNj42zcDTVcidnYy5Rtdptb96XjEA0DJGLvpTkMyYWptMhEqBRdKvpLk5
	 5wc1DYYkj2++CvpQjNArFyk+TekHPljCK06qImH3E039udsGybeSfyNzC9mRVmmv5dvRm
	 OaiAnFogqTumQhxBLTWKx2Icm8Ek3EHUVnV76G6omWOKSbMzMUnKqb/lug15iKI7TfkgW
	 TW7GOBJ5PemLlqQwV7EGqHGAdt/HmVFBCw2Era4a9+BQQxVDcaQv6WQkSTfZKuLG4GsFj
	 BHaGKdNGb9YZizDRjvSL1ei19GQwH+JVBjY9D7NWf9gtrPmFBVJ4t4I2rtJ8BpcrDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=S06FsR6eM3VG3daGX0yqKdKXIRVxH+YVOD6lFjbEVpQ=;
	b=aVUcefo9lm+ZJq5CaBqPylf3T7vCLN4M3SLUgjMmfurFx14Uc3WXndYEqzKsAHZnNll3
	 juMdsBXV8R4YqUDpgbwnriDInIpHf+6M5oK0imm93hnTyVCA9RJxvshSS05mrjau/SNuR
	 4tLQiVeJwqf7sLF264ptSJwmouq61qmdwRCShqLh7/ZHwWC0A1zSPDEE3t7Ox3MWtIpyb
	 23DoIIIPao9MrMhwFvbZO2+1ibM32WKAbIoOFSOwm65tRjNlud2lEWABrbmzmgMd4Gmjy
	 fNcidL4hjnZVnpXicHJ2FrQuJOjpx7LpmfDt68V82WgfAYD0cJSeRJuUNV45SSf4ZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwqktJ2g;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B64606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B64606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwqktJ2g
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f2384e6587so322439b3a.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611678; x=1798216478; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S06FsR6eM3VG3daGX0yqKdKXIRVxH+YVOD6lFjbEVpQ=;
        b=UwqktJ2gNCdC/UMVpmWuz02kHpapQ2lSaymop2L6Ne0FTGRcSGlsPEVr3jpwzv6rJg
         DrmjxiGBfYrD5OAtSLUnzhr6Xg7sW9C+XfX5g2VpkLd9cdfGQBJSVIcvIeboFES0YwQd
         HqMi2VBBwJwlL8aDZx7R8mMYp8w7vLDzvioCIPNJIQKwijfy2v4u8Xj7uPv7XD+bSIxM
         yrKYpOZXxaSRg4NyAFt0G5sIRQJyZYQcfy6uSQRuoAfKwUfDhM/fAkwqRLNKOMCn2Ize
         +bZxhXh1ZMS5452r0tL1gcmWmpez1Bn8S7Ix/+Q8jhtH7tRuK1wI+SDQMqD90APGH8Zm
         xvtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611678; x=1798216478;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S06FsR6eM3VG3daGX0yqKdKXIRVxH+YVOD6lFjbEVpQ=;
        b=KQeS5hEkfmz+ClzYsaQuLaPVUfBVuxzcMBy4oLRe0XsDsnakyUl9NyP516rql6R589
         2aqrkgzkU/PYJZkA1+R3qK8LVPOCJJf+7klnUyRht8MpFWbMqsbzxJldbAssW4z8QtzH
         YfgncsullcL4gchRCA9++w1NHy5ofGOjyqT1eH1pGiKhKJT88HsPUMMPzKy2GIrDL1TJ
         xc1SDcakdqxEXEbDZFxfGc/r3D5tYlYtLpu8zJK0BPcf98Fwba2RZpMrQLiwT62yBdgd
         CLvsCTqoNSOJaeyI0icQOarIpbGyL9cby5BvYyDgj4KjoZDI5av1NBAlJE4gPpTxSTNT
         lP8g==
X-Forwarded-Encrypted: i=1; AL+hErGE1kj61y+yaJbpL6KpGrJikJoamlnkR8xagwiCGa+IAKxMsX+Itm643FGqsKDBEloQ2CXodAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRFwyvy+CzqtT5pABNjHHueRMABvxmKzemQp/xJy/bYiA5fcsr
	YdzLeuVwlteswtNOP1B+nAvDbZc9CRpFCGxakyG31CVvdfwu8Cd7+biF
X-Gm-Gg: AZFdTZce27sQMKlic7WoRAwU4TB5aLMEi5sc/AG7CZfKoHLAc9uiU2LvRYE1Dz5kLGU
	hJQrEXcKE1cHbGsOoa9lXvXI226kPvD2HQjUVYg5mx8zBQtamnCMQsS4gG45KQKenX/xsEyRIvc
	7VFpM3X3bBaxYt8PxvoeecDoaMXcxjHzcWnX7VsFQjwqcqLIF2WqXG7eWADA5i0O08n49b8lgS+
	2oX9i6dbPyysDK/NJpuehtVsMvRZKsbXfAWOfBz8CI86RW0td4jwaFGAG1ebwYrY81xB0myD4dK
	AajcoVgsZz1ID2CLdCfmsqjGCBO61da5CSh7Zn7fhP/GS2bF48O3dK25cz2E686nPfzhCh7chH8
	Z7H9raqywYrk3/JmVMNUUmXLDBIqhd+gx8Spa9J5akAnN9YVJiy73G44aH4NVq+Daz9CbKyxUax
	F5SgaxATbYfmNa5W7bjh9Z2izcJuGxpJROULqPt6fdFYjeNY6ViRFS6mOBnDZHVZUtivzgb0hvo
	OLKcRvYh8rMKfjZU4ysKqY8Ko5+cb3/Zk0ZIRslj2yt2z5VVJTy65aQaSZuNVkmCMCBKNMpvZIL
	2d8wGjdlPNR1obzoTjfKI337b1IouFMEjer9vl05XFqt17GCwV0IGat/x7rq8iTNuiJMtiavO0Z
	V
X-Received: by 2002:a05:6a00:a256:b0:8e2:1c28:59c2 with SMTP id d2e1a72fcca58-8f21061c4femr5169703b3a.30.1797611677793;
        Fri, 18 Dec 2026 08:34:37 -0800 (PST)
Received: from localhost ([172.56.104.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22b25238asm2211375b3a.13.2026.12.18.08.34.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:34:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:34:36 -0800
Message-Id: <DNO05NNZX7D3.B77UG59WC6MN@gmail.com>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>, "David Westen"
 <davidlwesten@gmail.com>
Cc: <mail@maciej.szmigiero.name>, "Sergey Ryazanov"
 <ryazanov.s.a@gmail.com>, "Johannes Berg" <johannes@sipsolutions.net>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Abdun Nihaal" <nihaal@cse.iitm.ac.in>, "M
 Chetan Kumar" <m.chetan.kumar@intel.com>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net v2 0/3] net: wwan: iosm: send the host sleep message
 on every suspend
From: "David Westen" <davidlwesten@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124172627.41847-1-davidlwesten@gmail.com>
 <8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com>
 <DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
 <CAFEp6-3bFjv4C99pfFtrND-WUdt+2ujTicf9YVyiZr4t=P97Bg@mail.gmail.com>
In-Reply-To: <CAFEp6-3bFjv4C99pfFtrND-WUdt+2ujTicf9YVyiZr4t=P97Bg@mail.gmail.com>

On Fri Dec 18, 2026 at 7:58 AM PST, Loic Poulain wrote:
> Yes please respin, I would really like the issue pointed by Maciej to
> be addressed/closed as well.

Will do, I'll respin for net-next. I take Maciej's issue to be that some
platforms may still need the doorbell path. I see three ways to resolve
it and am wondering if there's a preference for one of these directions
before I start on v3:

1. Explain in the commit message that this BIOS has no WWAN _DSM, and
   that the modem crashes on the doorbell path even when it is kept in
   D0.
2. Add a DMI quirk list for the doorbell path.
3. Keep reading the _DSM and use the doorbells only when it explicitly
   asks for D0L1.2

Thanks,
David
