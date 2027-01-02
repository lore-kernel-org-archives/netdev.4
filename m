Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798917298;
	b=VT0K7/ar2SzVewnaj7JfBTEKnHGoUV1jwgGBDQlYxjnRLYLIRzuWuWISeKj+QMPdNa/x
	 eQIK7njU5HeTPoUjRUHMtux1R2Qpl3GCycBhWZWpHRNFPGPdmEtVvKCaZ+I9GJ+t2CgtQ
	 dR1AIkcGjPYuHV29/3/ssFiiHBzYgNmegE66WOYDeeQGXg7FpRLcM+3AzmNbVPAwcDnO5
	 crWsa4rjRfgcKeoiFZGVFbvgvcv9+aTdkYG+4GDvGkrar9KSG7FY9UvojSx4fBDovVDYx
	 wuUeG/mS/wW9YebEtv0Th4xgFz/He1fm0JTcu1VozSAQ0YBfAmlk2uFbH5XePKhWgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LHDNUZaUYrUi8Rm8TedEQVA10WNbafNdcvjvCIlltx0=;
	b=N8XdVU/VzMzHleMzdd/9M7Tee9uueMT4WLZgHsf8zl4rbe/Ol8cmzmi19xxOyh00W0T1
	 WUO7gGSJu5GjQi/LuxSmHU7V3D1+tBT65fRIpzPuW38lPurwPQoDXq41jKRlBMY6I4w1c
	 5sANMNjJ304yZVIzsq2V7nEOZLhted9jtTP6LzvneIZV+o4EIwFCWsXkeNLVY8dDgm2wb
	 JHI3YqNuYlJCy4hFuKYs1QWy906BuNUzuDMI4XK3uZveiAILy9biTU8GfXnAZd5uDdH3o
	 BeL0D37dhnsJlUxj1V2NyAjQc1breRfcfyx79ZbuEUjLKmODpZEqDuYBLOGR4zp5xNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zm/lep57";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A39E606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A39E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zm/lep57
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5588e01920so1453819566b.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 11:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798917297; x=1799522097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHDNUZaUYrUi8Rm8TedEQVA10WNbafNdcvjvCIlltx0=;
        b=Zm/lep57hr2jOLwCug7L6RHFelcqmA2CUkALB95UQvLmrDvKFdN9UOqMrQE/fg1nC/
         ElN99ZBTh9ZC17+3xc5jhhfWyxwKUg+jnfPzquH7/8DxFEGOzbZylnJ+DpsdY47iyH4r
         JNsyE4Eo2T3yXrwH/Ma+HrUsTzOmgaUWVNz+bONOJ6M9VWHEfj1tCZrVltfyHa+6omn0
         E+HcvsVIgs0Gatiz6cEEgLcweNF5yynFuN+Mrh+VCWN7PRbD1J8423luBPUfQRHlvRt1
         mHzlBKPEdsTOl3VObFpFeAUIxpNaPfOvgz2l7opr6NgDavmM3rXFySwfTgPRM5e5Iafg
         9BAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798917297; x=1799522097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHDNUZaUYrUi8Rm8TedEQVA10WNbafNdcvjvCIlltx0=;
        b=gSLJjgH0szzBuvzZJASU9cUBAbYfH5curILxRBE5L3QtdcyW5BQvmEsZkUHTEFIHVN
         PviJ7yrbrMPA0ZhMewymsD2BeIphO/+txSgWqTXOkldYccAgau0v6AhV709tOg9A53DF
         Nv7xEeJTyqUDHAVca4ZI6In4C7ND/vBBflvXFBhHjTw792wWaQI8qfkFrO+eB5J9QTWt
         cJo7tmpVbS5efOKoQaMYvLnpIXqnZvzysUsq/Sld6LVGnFZAy/hK9Chlon0KOU+u5l+O
         uL8g375w8n1z4r0YHoMER/1j316I6KfBVjws/fS9LDTzMFoT2wnWFf9EmAKDmse2kYGE
         /Jbw==
X-Forwarded-Encrypted: i=1; AL+hErHCtg1h0auMJDcMtxmivrx6GcPDcrg4Dquz71G+oNk8l58KNvZOFw7V7cKkA8xVzByJ55Yec0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC130aEtbwOPg9KS3znYYQbNPmFG3jn8b6zSDBHc+ZqBBE/y4q
	O50fPsNTv/h3zBs8sub8VsnQlPXnNpqLgWWO7Yyuw3e3O2icoRqYkeIF
X-Gm-Gg: AZFdTZfH7HCeDlNP1YaQmd+sK1ojRF62lU6iUfmsJf2J5oONBduaCFgL72F85KvRs5L
	wgxdCC7pEBB7pcE6TvmVYLBVWH+w9uKDdY0pNnQjC8+2iW1kprzyxJXbbTwD0CxeUBmXiOuKQ3G
	W4CQg8mW6nMdTYCzCxL1cOUJ7RU7QcEKjuUkDXKTe7txVD/PT6phuYM0Q8kMpXX03zKTMkTu7Vt
	KJ/Cz6oyjGARtFRy7LaWB883h5rLrb+j6aTCnPURIyInkW6nApYAAmNtf7flIyiXKFB9PReGcr8
	C9th5MZH2zm5VHvJXHcjhIWl12o9wTooI3OoTDsx0lq0dg1ybIIxBZ7Cbn8fALB0r3eGbRlFjwE
	GqHvl36Ac2iIKKVBRCOYv/KVkLXLchPoiaefGJGS9TBBk0c7nnITHbavfyEKOmuCefXiCeO6rWC
	D99mfBZZH3zhZF7V8tC/4sU+JpZOGaMNPjyssI6zVk6HkI9Y2xPNJrm58afGl3DypNIsnBGVq8l
	JSD5kyCMDs/5R4c3a94wVCgxrnvAqRjbEh4QUzhhmNdcKQVioSCyKi5K0d9cbdbcugllE+NqzAd
	tayQgP+jyHNfFFNkm3diwpc2CT/apl1DNPpFXSdRAGL2uZyvj0zgtgqDGU5gwlic
X-Received: by 2002:a17:907:c1b:b0:c55:4eec:57e4 with SMTP id a640c23a62f3a-c59ea92f74fmr2036619566b.24.1798917296613;
        Sat, 02 Jan 2027 11:14:56 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm1287584866b.35.2027.01.02.11.14.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 11:14:56 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: Jason@zx2c4.com
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net v4 0/3] wireguard: two fixes for peer removal, and a selftest
Date: Sat,  2 Jan 2027 21:14:55 +0200
Message-ID: <20270102191455.94867-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jason,

Resending as plain text, the lists rejected my earlier mail because of
its HTML part.

Gentle ping on this v4 from December 11. Patch 3 is the netns.sh test
you asked for in the v1 thread.

I also saw Chris Arges's "wireguard: drain per-peer queues with
sentinels" v4, which reworks the same part of peer_remove_after_dead().
Would you rather take these small fixes first and have that rework go on
top, or go straight to his approach? In the second case the selftest in
patch 3 may still be useful on its own, since it checks for the leaked
peer and keypair.

Thanks,
Andrii
