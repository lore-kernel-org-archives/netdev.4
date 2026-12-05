Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490574;
	b=OVP1b+7Kow6Ui3Wj5RxoigLZoK5u0tg7yD+orpdBcopVaxZfG2XLt30APLscvCCB4HhL
	 nR+av1404P8yG6iAndsioFBR2t6B4cwgb19NVifjo2yi5WqWhiM3JVP+F6+td/7+bTnbu
	 NjYwp3SJF8EExDYufG0dEmbUO9S1rxzj52+TbfUhMFIr+SrkA9pRwCpYddIMdCy4wF53f
	 CL8flomIfnffzehut5+r/+4es2Bkpgs0LP4CEuc8qVNhoSWBLrmg4Ka7oELsl2xKRAEh/
	 DMaglb5tBTFaz23Ah8ifGgxmVxjgF/SXPbOfTmSeoVIcNBmIZA1tGdIVQ74vdhh8K1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHetdpADcH6Ayx4YMWKPNPO/KfEXEklIUV1/qd4U12E=;
	b=19pxxbPHXqmIy7zIGHt+PBPna0Lj1Xfd/tFlBZGDESrYSXIOkr8V/1K1noe1xS5Ld0dC
	 HlXECtNwD8DjUyo1HjPwYfny0ZCoS/AnJiGPS0+hzV5k00z6G8ldQ8gZR2xF0rc6abaxK
	 c6CqjMaAbSa5t6G/klvm8njIcA6baZSHQOBVGjbIibAJ1hdz1lQHyqhcE+JDUZKJQ5uTS
	 Ue8J2MP5a8djxut02uSfH3gy+RFe3xukMWJf6C0beXYBKbwLD87FsN1+oRH9j+d2g1GFf
	 eAmIlj91N3355Z36hcSEQWnxWpy4eynZl4p2LapB5PMBP5PkfH5/i4QikcQ4/1oCyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NAuUYbsf;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E04606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NAuUYbsf
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4405304eec.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796490572; x=1797095372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHetdpADcH6Ayx4YMWKPNPO/KfEXEklIUV1/qd4U12E=;
        b=NAuUYbsfx9tQxTVZ2yuaVOdq24jvCaqQoan+Ch/WAJ0n040/vmLycxcZwz/W3vLPfO
         R+gE4uNGux3WvpF0isobARxE5c86oHWgQ+lYAMrsw4drN5C9EIXnkY/4C8yQRpeb0uKG
         qLrXhgEPR5+rdeTGyLQnUfulnWVXveTwZ9S08=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490572; x=1797095372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHetdpADcH6Ayx4YMWKPNPO/KfEXEklIUV1/qd4U12E=;
        b=C5ewdm/AxbwNWuPYsYVXOYLtM+kz+6qX4xnEhLiZ/MMvvIGe0RNfzXiFPmV2Z/bRwG
         7VnYs7rZYpOxSPS6A3frZk9XX/obeudTHwcX8qC0KtiKvKVL4+dL9S/oxO+eSkX3Kug7
         crb43fntHfiM94rOPDF5M6tyvUzNQd6He6oIlK0Vsvh84igp+nAycDkKDZseo1Fae76D
         Mh9x2yccf0Ymp+heg7k6x11KRMtNd2GkF+uO8EdckePt+ImN6oR9MiM/3DMoZFchoNgJ
         lx8l/F0WauLy6iduzvHBB5ugUPR6mSr+C1BCgCC40xBeNf3xKzpRTUV9bd2fkJaja4h5
         Znxg==
X-Forwarded-Encrypted: i=1; AL+hErFFZ0p0Off3NRW8iUURgC5yJlrQsAUhsuBRzJiSz4TTGkykRsN4E8t8I/ZJyQgCWCdeUE7HfIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uESr9XPSnFNVJL+OFxuCRqgBHgKNiVrLOY5NyGpFvDVQXHFe2J9
	puGm8hDJNbtJxwgbSm2aFNyQRvWkqkX+2iN6FylLgF3bc8dmOwNrvJ6QwnFpHA9ymMw=
X-Gm-Gg: AZFdTZdElc6W6ilPlO4XTk82N/lJg29/LlSVndVhGxWT208LRI54ujaXvLHIOj33q6e
	+uHml/eXd+wdMskkn2j8uTllE9kWtMyo9rQoYmF8DGMIQ6gNZwTHRC1lfld/YzQWkEDvDXyxx+a
	b1JTo6KlB3ldzsMlruk3WNsrfGwSfSGyhSDo1EuBFrPkb2i794zBfyRm3CQfc7rk5A6vm5Wdq/B
	4YpGLqVCLrCLIGJ3xpnCvxPd9yY52CxQd01YSDPevaY9ht0STVf8TwyLZBCJ744rR2m3SBGFa5e
	RiSeaCXr394CWVQwVugvTa72GxHqomI9PrZMRb/xwj96kQmKIhdGzFMdtSRHu/IoiIZA3LovlX1
	UwEPVsJiwjEalSG+bA6mbN/Bfib+RuaM7yLCbDkaU7wXF0X2bhd6pFLPYpLq2vW+juJSsLsAC6n
	+k1bYipTY/YjZB//FmN5uS17LxzPyIZl2MUE4zhXc4riIRL/jO81xpSchWk1SDwvYaMoBCS/j23
	nfP5Uo23DyRdGBZI7+8WnnwjZhZM9Mmbpdb42TtZKYhVLVH+KNdtyo0J/zWxHhN1ZwQ2KBXSHht
	mivHIwaUkLmFktzmuGM29GUMRQYWTzhJnd10zuL4QVWWxkX0yEUGuXh0cXklR2S3OLDQvRRvYjX
	+UneQlzUYgQieFdBJZZ0w9kPHfmz+1BWJNuuwSM+JyCuiTm97CDx1A5ajMRBeFzmZ
X-Received: by 2002:a05:693c:42dc:b0:386:9b72:274 with SMTP id 5a478bee46e88-38752199d2fmr5320736eec.39.1796490571684;
        Sat, 05 Dec 2026 09:09:31 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm24666045eec.21.2026.12.05.09.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:09:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: pabeni@redhat.com,
	junvyyang@tencent.com
Cc: juny24602@gmail.com,
	corvus@tencent.com,
	baronchon@n7mm.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	horms@kernel.org,
	jhs@mojatatu.com,
	hadi@cyberus.ca,
	jiri@resnulli.us,
	netdev@vger.kernel.org,
	kapil@presceralabs.ai
Subject: Re: net/sched: act_csum: reject over-long packets before adding the offset
Date: Sat,  5 Dec 2026 22:39:24 +0530
Message-Id: <act-csum-prior-report.20261205@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179629740500.2548291.10616450113560060327.git-patchwork-notify@kernel.org>
References: <179629740500.2548291.10616450113560060327.git-patchwork-notify@kernel.org>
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

Hello,

Thanks for addressing this issue.

Since this patch fixes the bug reported in our original report:
https://lore.kernel.org/all/20261112075159.3552470-1-piyus@iiitd.ac.in/

Could you please include the following attribution in the commit message?

Reported-by: Piyus Kedia <piyus@iiitd.ac.in>
Reported-by: Kapil Vaswani <kapil@presceralabs.ai>

This would help preserve attribution for the original discovery.

Best,
Piyus
