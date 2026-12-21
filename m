Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879033;
	b=G++3b3vZu20D0Ey1CXq3AOS46IUSlKIoSzwi9bCBxQRXbIDy1ssczhRYXUw6MIQ/EbR1
	 Pnpd6drX3i6u5Xi54w5sXqRdaxGMIT+x0XGCh1PE/ksLNO+OVXrelQbDH4Wmk/XiOnzaD
	 0ywY5gkl8yO81UBo5shzXMxInYSFq47FR8IGA30FMAMMcvsXGCl3sE/jvd00EZ9qIrUFl
	 2RVJh65NdwtZQkTK2Dbkl3AkOcfRbij6mfJWVn+Ah2UXJ6hVRkN+pPMDH8QkNyWniedJn
	 +0JaX6tMQ7f3KE1i9lyJ0Ez4A4LKs/OJiqldtvRsbkzRaS6kyX0CqyUu3gF/rtfjfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2zxv64jEUXGTFnUdvpdqU9CALOqLf8kSXfRO9bk0r7A=;
	b=xdSG3QY9CR10U3rIgwfXqu/1hpF8pqG8btOcz5BUvnmSyH/wED+Vs/d/C53vWZXXWbdr
	 CIsy3vRLzJozzBqV5LZD/b33Xzbbv75buLy5QArEtDjEMgIG2MkUpzTCFS9qI8ToS7vAt
	 ww8SIpGGCxD/lrrwI6SW9nYXpirv/b4ucEBb/dkPrdLI3Qe2YYkVg8V1bh0KzfKSecuh3
	 5943YDBmCqOGOIBQeIwnug3lBgQMFS1H+pOmhzdCsNDNWadwCeffB+rcSyYj43wSDicp+
	 gJxokLipg1KmK8koWIgOMEWMbIF662KmzR+dmdwsDLXcQ9Kdae1DccJKgIDQZjOhelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlXXZ9qZ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA93606AB0C
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA93606AB0C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlXXZ9qZ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566b9e2899so13083266b.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797879032; x=1798483832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zxv64jEUXGTFnUdvpdqU9CALOqLf8kSXfRO9bk0r7A=;
        b=HlXXZ9qZ1sGUblOr01FgtxS3uMSXY3OK6pIHy6hVPEpo23eNeihp5J2jhGEo/pYpAU
         9bORoxJZJg9F2UkL/TFcpeqH23YWwj2MRnMdQaW9YgA3aYD5upc0qTsr0BAcrBonVQ7I
         W5kzXgM3yNanV8PTJhhDNATkIrMzEMEHVcILfpKtQbPzH4D2XpDBvJN8znKidnjwMmDf
         KC0HKh9c1Zl9cEKvDEkn3BILUi9oAtrmn3JfAxEe0G56VMSn0oGB0++dNdacO5vrt9kj
         R1ir5hFaceGrSR9cp4VewtAXaUsBj4cJ0YeczKhsfEQm7spuHYLfp50RB0Pwijb6f1tN
         gmZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879032; x=1798483832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zxv64jEUXGTFnUdvpdqU9CALOqLf8kSXfRO9bk0r7A=;
        b=UzGP8o223Nsw6W7B7BUgCq6c9eeKimcGV51GEiTU8LCbpJL9Epmjog/lW3ETR8kjOw
         HbP8EHSuVqg7+Nbv2U26ZWXGI8mr3ZXP/4LWFWk3szHJJo49zB+oO5yNKJp/ODavG7Sx
         NmD1BpEg+IGJff1+nsW6eYuMGfWjshwePG1SmIc04jxrp9OEoBjr+Ue5N3LbJvZvg56O
         yhYMYja8cXUCrmijsBO7iiKd+PwUtg1ivz73PbO4lIZnp3JjxwXbT/i2XOZqnfvUSy4m
         G8LVDwny7OZ8hFMVkOwfvRY0WJiXJaSw2a56y8TX8Jct3C0ou1Oo/6lcZaDGRmfzMKwG
         WdoQ==
X-Gm-Message-State: AB4q+uFIJ+sEjePlRqcbQ2+mf/PKuv8rBT5W+0OAT4k5og0kc+CVIN/U
	+ddVrfjvmsIlIMa3Glbemr1Lcqu/0Xj5CG1XZI93Vh71/ENcbAzxapM8fu+ZiRe/MVN/Ow==
X-Gm-Gg: AZFdTZd2sJpVgCwbBLqZe+Y90V6p31lhHhpz6fxCwuoSgT7+/VOJuL7uPWxXJ1YnMUH
	gTQPW5iEd/wBWLaJfsHEVjv5AFvvFgc7hWoEIBya6/nnqXrqjQuA+0s0scaqW9fyIJJfrDMEK8V
	ZpPqUFpH6B/KCFiO6rp9ZujkQcbH86HYvOllv6V6PoFd/AuHkynl9VAHFRIXO9FN4F7n+JwJP1r
	A0RT+56X2+0TbdK2Pa9xLCl6sI+pa7auMCxAX/P/p5hXSbBF4/eUH2QtGt3d/ZVniWo3NlBLI4g
	qT9UNqQanLHYwUuktwv+xtvSrIGTGAG7A/UY4qiFpC4t1kvFIp4NdQcrSStz/3cC9N+QCK/vW+j
	phs1u1KKk1BhDtyrwa1zEkPOlxo3zRR81jhy86dU1mlXH0ynkba7Iej55P6kx+OxFKQElCxBwLD
	TlU33eXs9xwTe9zJUc5LM9Yt9hclhIuYJQvfHCmjs9egTsJzA8teAfjD97tSPrBwWP7CcEdDD3S
	qjs3T3X+T83HfgdxqsxXnge5O5tT9ZbLeBnCX3RHrzfZ9u49VHZKAyIONxyhbS1qCx9nY96zSv9
	XVeCrrRBANH8b1vjDn27H9cF+eUt1/umkzFef2FJcFwf/yGJ6LH7UR0Trk6kgg==
X-Received: by 2002:a17:907:6620:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c599c1fe451mr506617866b.6.1797879031696;
        Mon, 21 Dec 2026 10:50:31 -0800 (PST)
Received: from ccm ([2a00:1598:d30f:a700::b44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm187750366b.40.2026.12.21.10.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:50:31 -0800 (PST)
From: Yongzhao Chen <yongzhao.derek@gmail.com>
To: Alexey Golyshin <stas2z@gmail.com>
Cc: netdev@vger.kernel.org,
	Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on fixed-link user ports
Date: Mon, 21 Dec 2026 19:50:30 +0100
Message-ID: <20261221185030.307283-1-yongzhao.derek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221075319.1852612-1-stas2z@gmail.com>
References: <20261221075319.1852612-1-stas2z@gmail.com>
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

Hi Alexey,

Glad this finally got a real reproducer. Thanks for testing it on the D01!

Reviewed-by: Yongzhao Chen <yongzhao.derek@gmail.com>
