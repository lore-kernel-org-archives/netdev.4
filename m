Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668800;
	b=r3ZP72jGkhQiezHZk8YBHO7MvcHTMz2DnwmSNgdg6q3YHZwOm3HmkqAoPtq6nbyK0YFm
	 k+NFIHOzVW+Z0AK9dUakPuW6pFjjP/vC6sog4FTIeIif9lDmrgD6VAwKXr2Ayystibf61
	 ST4VhKLq6scmyUHGOJudNYooJuVKHeXcByl0/CdOZ7tYKG0EesqZCLRk+S7Rh+ivHLK3J
	 EYquFhMNYLaqhH3xoCMiCsELwHXsbzSfPsEigY/ZguDYsDUblJFaSOxrogW+SJe+VAEZ2
	 NZAZK3ERtwQs1d43fAFq3AEw8G0VMT3p7OuHNFCuv3WSo2hRJX65xce0HTuwBChDLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Kkwmiv3rDEqDm7lSg464+9VSoOH08E4Gb3cfw+S+Fhk=;
	b=NpXBPMa/OsBf1VZuZXfEeNA/Nuxt1bHq6erHmoXLyA1Nb+s2t4WcbvlIQJ0Rck8Sl79g
	 ChCZzPMEdIRYecmJAQHcjiHcFbQgosLiVmGMac03sxcTOH5qzXIKGO9wb9aNoz3QATIpo
	 sAHrnh9Z6xqq1OjO5TaFa2xKn4ciZVXkx7mJD9Hwg4z9tWw9pfUOfpOoDJz3LBH1Y+cLg
	 laeTaNEnjRP05oQ+K+sxJZkHiWbU6e1K2a3QoNsUTiitvWCwaOJHNuuLbYMQCQ0/48Ixq
	 tOYEzN4DGAmNUHxlwnNmhxveMP8Ve6m49WNdC8DygGZ8sA+WDqRKG9IXquG+msBhcFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec8zBBRb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A43606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec8zBBRb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so68826665e9.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 14:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668799; x=1799273599; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kkwmiv3rDEqDm7lSg464+9VSoOH08E4Gb3cfw+S+Fhk=;
        b=Ec8zBBRbOrMSb+YPj+gqygjA9ZyrwwIIjDHoZhYio2IekrM2j6ItUZrGuY27uBvg42
         7vVV/f5DunQl2TYAwCP0YEiGCWlABmmWRIfG4I3LrPuqeKq1G5YBEWDrJa32L0GaCX14
         en/vQFxqAIe7shmykuLl0zhmThIQLZV3IXb+gh1FFEq5Osxdn1b3TVtvFyqWsDlzQjvu
         xRBrElnKGocScPmY7kFD6su3E7OFounN1ClDczKTVM7GUVIrWfMcNPTfOqEs53WC/3NR
         D8rUwPLpYEYqk9tQcu1gDf6RBF3b8cV9tjkUq0glPpDdGAgxbjaa3Z0tx85ww9hWNjSV
         47Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668799; x=1799273599;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkwmiv3rDEqDm7lSg464+9VSoOH08E4Gb3cfw+S+Fhk=;
        b=e9TD9a6CozhUYDSdWqmB7LoLa8/q/JXGE8HiAQiTnrg6hX9IoVndof5Zcuh7v9dK2+
         L+T9aJkcQQFpNIgXOu5kweLDEoWTlr4Bc8qa7NnMynXQcLpVRTl0MCrh6mOcE3e3xVJr
         L8Sfcl49+4fxZPGXYSow8VBcfGmHTocIW7bK6tkpsLGfE9vmpLam527XGSjH5P/HiSDy
         Z7a/kzY1OjHF/vfCBxsY50hqg/1psY8958Aw1PqDv7ztFWl2z0LyxEDUk+hZ03W7SehK
         u2UMRhLtERdlprzrE6RQZfN/Clt5inEHNWjH7rGUZ9cobBuLaSgpoeoKR6dm1ccqF6eg
         FHwQ==
X-Forwarded-Encrypted: i=1; AL+hErE/ryGDCaUhzxBu/PtUSPGMIW96lF73zHTrbU3affWAFpHWmc5mmRMjwuKMIuyKIO2WMykvFZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGel4Ep4+Ek1N8wpQ8UIkYwtqB66aBEpnedFWBigKpt+3oZKDrv
	4D56b+mh3XRkZlXKrm2glnfozENt7+hltZcw2dcOLTAxnmhQQ+//A8Xn
X-Gm-Gg: AZFdTZfGVefVFuwz1UhebVhgXT5nO0WZ+tvC1IygMxeagv0hTgRbjk64/RxEbCQcjbx
	4VDWFtPir/U3cIHH7A8tWrvU8S/dl/LwJkiz54K7qPmROIcIhvQlnXii2F1Q1c7k+w1irQN8KOP
	kqDshcRkitmnyCbDL8H4JS+r50NMc3CagKkJ0d2GucaAE589tEqlZ0u/5Wqf1X1H6LRAZ/wrUdo
	covK++Mpihzya6PR1OY1L7+olDguY83Ys+vM5haRZqgU1JYUQ8xxpRnnIfqZJoDKGRmJCe5cZM1
	7rvOsf+xYHmpPNCh6XgGH8lEJDIt4dp0UMDtctFPqJLBLnqHFupMhNIgdI+9UOCn7mFMVy4cWjo
	cf/vK3XvOo/G6aUOen1HeSkpm2vjwe1a+phTXgzyIONo8NgJGq+zroBq0RSPr2cnlG6Fshnyaj+
	gV6TQt8+axCV3UYl4ho+D86QZUYCdDmdo9QEZF842PwAznuPeJwp/wOudeLlQR1+QDRxJCpertC
	WtwcxEl0ALAW47AF/eEs/aHQZlCyF5XlY+lWlTDy1eJPshqKshFZNZuXp+F9T4zrhjNAuYO2nYN
	jW758Edu4gIwWaimdZREqzmsSXvra1/wsGH+of6XiYHso+eOJNXUDYpvWxY5oGg5fsEfcRiQzgl
	2D8PQGpSe6AUzFIKCrx2mM86wDT0dfdAVF0B9QS022rRnBFZLuXXjW1Cl7AVbVPq1ePTkNYImcN
	Pw5Qvcx4H1CHDKuX0386taLrdxmLxLt6zA0Vwttix5LuqRHK36MtE=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr420022085e9.33.1798668798645;
        Wed, 30 Dec 2026 14:13:18 -0800 (PST)
Received: from localhost (79.103.16.154.dsl.dyn.forthnet.gr. [79.103.16.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm560364675e9.2.2026.12.30.14.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:13:18 -0800 (PST)
From: Asterios Panoras <asteriosp98721@gmail.com>
To: love09010224@uos.ac.kr
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 zhaoyz24@mails.tsinghua.edu.cn, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: 802: fix out-of-bounds write in GARP/MRP PDUs
Date: Thu, 31 Dec 2026 00:13:03 +0200
Message-ID: <179866878371.2979155.1004020526968900763@gmail.com>
In-Reply-To: <20261230041733.1521823-1-love09010224@uos.ac.kr>
References: <20261230041733.1521823-1-love09010224@uos.ac.kr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 30 Dec 2026 13:17:33 +0900, Seojin An wrote:
> an MTU of 0 and with a wrapped MTU. With the fix, neither case panics or
> triggers a KASAN report, and all 150 VLAN IDs are sent. [...]

Tested-by: Asterios Panoras <asteriosp98721@gmail.com>

Tested GVRP and MVRP with KASAN: crashes without the patch, clean with it.

I also ran garp_pdu_init() and mrp_pdu_init() with 191800 MTU/headroom
combinations each. Without the patch, 1632 of them leave no room for an
attribute. With the patch, all of them have enough room.
