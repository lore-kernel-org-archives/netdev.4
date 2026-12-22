Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971207;
	b=3CHH9Db4H5IwCRgJtE84bL1s5JN6ZTkQo8UwDEx08BHjBVORai5N3q27u0Z96QHjmN4S
	 czKN0Y0hEdV5PpcPiSjYsVKjW7mLUOr8D6e9NqUU8N09XLzPP46MsqAKio/w/d+e7n7EU
	 Kg+V4HkzeF4KThIG1NOPlDtHhWmEWE5xmeYfeOwa8omn2FbY+cXyOpqMlZM3uNG6sG4xa
	 KYftJA7NS386d937cCXY7b9mTfaMZwSaSPztgbgjTNkGvmRKNbI29HVpFjZ8az9H7TKns
	 V7PWA8JJlMcPG/SuP/V2/LrzwIZoBIZwmSfgb5nb66EqK2MCb5/YJwQUoC55UsBdnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
	b=eRQocMRu1eEkVSV7bn3weK+sAFsHEjObNWsqT5zJ4Kg/uIJme9XtMM39B6zCy7Te9DfD
	 SzZ2AXOTGVDK80C05tvSsl9+El0nGIoRsoW7QVpOl3TeK7Gwsxa+jqxb6eqqyChCng4Vi
	 6zHEE1qwqtIPwQd14qeNMw78tG1bnxuSL1lk8idOTLwNvQZQeaMR4xGheXPRWFO65TZP2
	 E4FTdUdS0KTs65gJ/U2wYtEeFkLmmoUwx057TS4ZIaGzcEb+uQibS5fLCOtv1JgO6HNqx
	 FySlAD9gw4wY3ZecS2V9LoEXMSw174vc531Uh0jLQ6oF28DV6YQfBw66yJcQ73L8++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19D1606A684
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19D1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59da68672dso190254866b.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971205; x=1798576005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=zG1HSZd4feoCY/NymYHUDY4NWq59C4KCK2bg2CkTLT7LPC1BXAGDCVzQVH9MfhTviz
         a0tpNPNKBNQtpcC5+LhQQP63wQ1w5Wxqn3jVWJlV+UN42aDCTHF5mh9BJZBkLybb5nzq
         NxcQvGwcdWhIcbsHkjDGinCbzIGOacdJr/GKrBPfSOdz22HtfoArzYOWFPfToHM+aeUz
         5i1mHZLVFkhmqTvMZM2b6cP789ANXb0BVVq51p3N9vd9lt0Zzp9hO2iUx+tQhNrd/8eo
         pdMeVR/I/OOOZF1umtb6+2umopUoUQBCtuLuDgURXoZEMTQTseiy8vl9v6WyA+Fr+f3Y
         3UfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971205; x=1798576005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=s4ijYcJTFNwlD+WyRk6Ea9H6xK3uVq/cZC5yrINoTzwjDiBBe+xQ/5HT7jiMWt3XoR
         1+flde2EHH5UaHK+bHTQc5OdGp9TijYQmMfdbzxPq/jIW7giCGtSS1p0oDVyTjC+GTQn
         Mwj/CSUylDaJe0dPnDTtexV/VyG5YxIPbu0YWwLaZiu+H4gzz2tZ85fRQfBV7s35op02
         8TDC7r7UeVPl9ZK/MWaS4oFcAQ3qDAGm9wBfMVTGYV3YsBNFhsK66jHZJ90+rH7lL88F
         CQLq3cOluSlrODzcFvCIKA8OrBB4lGPgLy1fol8zyqX0geNYg+JaW0f6Z571U/3kJns6
         rEQw==
X-Gm-Message-State: AB4q+uFkNRLa2lJeCCJJ4WMDgDyzFFOqjZlGeNZ77Kri+DEm1p0/Cr+n
	xyNofhWqrkmE2s5rHP2A1zA4974JAJ1pHZCEHpCRSXSMsEX1M18yTYqzCqD9e0B0790tM0Bmgj1
	nzzGL/W+b
X-Gm-Gg: AZFdTZeIIOApqmJRuj6CkNheHSRKpGGB3TiHosE+JsLrgBH0O6zke45+/e60DT96PBI
	ZnqcA4EP+xXBO+nP1/5572fOeMXm5S0DUarStNpwDFqwWnz1Uisqc4t7oCsykpPLsY0nSAV9RGy
	Yb0rIeVLBjYOdH+Ft23F8tWfoSj/TjLP7ILBLggfEBx8sbt4O4iKyyHfekL7LafSh+B1Kb3fOLa
	w2+tVADfnhJBTYRvrDIiuXxx8ndqkxIO5FLEP2gqguXI/GfW9ft3QOVtiaE9SK3ZYX8/2MQGnpJ
	dYwAKq8sHPBiujNKU1BBI8RFBh/FL2Q5j/QZMaV25IfmwPxvLNDd0urqpfv9af4EdhB+kb4K63P
	qnBItTlysHVgui6kpKfoLn1jfKPI3kQMKASqqwB45toWKFjqvT7aZ/3tnJgW8QSIF5ZJYq3bfI4
	QhUBI0fAIbRVq8ekLJoU0FOHbHf76uxo0cdrIjjdiixYlI2xqRK80RTa4pQfyKBlO5Zrth25z2T
	HVL+y+IGoLRKAlSTbu/ijOQjKHKBYuOg3+tvR+7vSyDMyFXZDA4bx99T4wPHg7grL9sLYrdeD3m
	QE4CtTFhP5PnnDufKt0UUDoW17HxI+NlkPJOSJrsCSfQOfQjrLq0dNt4e2BzMH8KiHd4CEkxMIw
	xnuQf6my2tqh2+szBNDZL3hk3duxrNGk+NVvLXewiw0AMv3HhJlWsu63YpAmMzgHGO9es0eMPDe
	L9LW+RbPwPqqFeIUpFWYCrPKoAKhqDONl7SqPCYU9DF3tltlcpwfJN7xL4rxzrWcoy05E0CPfmk
	p2LtP/2LD4MW1ngBKVnbx1FM3Sdvc9BlkSfT4uR/rPTsUgGWzVhu74OQO59pVHZciN+yqD+PBov
	wohymnpWucK8RjOclXCXEZu0urw6Muw=
X-Received: by 2002:a17:907:9407:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c59ea4ce15fmr223392866b.0.1797971205108;
        Tue, 22 Dec 2026 12:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm271165966b.83.2026.12.22.12.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Tue, 22 Dec 2026 21:26:41 +0100
Message-ID: <20261222202642.2284585-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 19 Dec 2026 21:16:58 +0100, Julius Bairaktaris wrote:
> Patch 3 records which sub channels opened and falls back to one queue
> otherwise. Patch 1 makes the channel count, the NAPIs added for it and
> the XDP program references held for it agree wherever the count is
> lowered, which the fallback relies on.

Please drop this series. Erni's "Hyper-V: VMBus and netvsc hot-remove
fixes" v2 changes the same functions, and it deletes the sub channel
NAPIs and falls back to one queue when no sub channel opened:
https://lore.kernel.org/all/20261222125904.95118-1-ernis@linux.microsoft.com/

The hang that is left when only some sub channels open is in my reply to
its 6/9.

Julius
