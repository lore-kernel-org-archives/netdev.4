Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643451;
	b=XqUwaDgbYqjPhDaBy9RlnDanbyK3tiRQyraEReBWZtRTICgN94gewhwKDnw5oZR3ec+z
	 JNz/QfDAgelIkrdNczpR9Gdu5l8qNi/5i+8ktAPa/yTSJPebzVH3ex95Mk7Br0WpxnV4L
	 ieoGGULRlqTjoMsRa5HW2OJTWdqPNG86y5uJD3RGP9OCmOZRWeegBQatU2pqq7y51TWkv
	 QgACJ+P6x219PsbJkUBAIyMlRpmX1a1fbyMjedn/hJtrQR47qoZRg9Zqkp5W2idGrBwa8
	 M2eu3e2hh8TTsyCOJlTF/0eQWVteYKMJhRLW/45duHuMhcHEOkfh9Bx2YsRzJs3d2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
	b=Un71vrkSfpZu1cukTFG4RzParqgU8hRpdg7yoHFi90Rwi2WTjrs+L3Tn23WUv2kDMSoq
	 puSqMafTOW87B3hTs9M5x4uoc78rFn5wikiqdVADoq5+EVobESvQQZ4oNq91A4EjG/agI
	 xKfLzin3GdVXvAFdRZnkVjoJ+zq1njCqzEfFhaIbakZAeT5InfDD/p23ReJcnSZ3C6Bqu
	 DWuXnPXZ4OJBf651INC85P9QylwR/nK7TmJnXknWZtxmyNdjPlRfLN/TihQ8BFQPv9mV6
	 vZyhrrfuLc6HrjPik5a6ADs/Mogd6YAuODn9kHcui6DpS7asqaKgQd8fhiXUglUVmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jY0oYdtL;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC075606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC075606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jY0oYdtL
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9541f7a9888so959644185a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798643449; x=1799248249; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
        b=jY0oYdtLRJTH0sAgas39VOd2+jk6X6n/RdHFouPNfQD+a1PyEsGfJXa01ZE6bMSL+P
         YbLFmhRZAvpFWDZX6ZTNDq3VWKsvpq338hZRm7uaLOA8q3nBeqi4j6itd2WcP2EAdALb
         rDMBJNAYpyQYy/rLh61hespw1up+J8pQzFmiPFjWIdcDHVgbxYN06Ht/XEflTIL2yIQ7
         f9uHXlie70mvsPz1/m1eur4SZw+0KKmDEq24Psj6udzvjJuKB94HL3ht1hT+Fg3j82eT
         Y4XrMkD9ythJAoZsEMqCeD6faTiIdGU7e0l8repObDkgjds8qmAinW8PX7yaKbIRPlYi
         zKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643449; x=1799248249;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/NkH67saPHpxM+DzxpILfbUA0SGFF97d6TYaPVHMv38=;
        b=TCrvVq7eFkBdHBdi6Op3wJ0xDH9LVqXiN0jzY/CT9igFWIEUv1Dcao8mCzXG9wCkZ7
         asmfbuaMG8/I2DXKWm3SrGm6sXi8yRv9a0vcAsvo6mVfSxE/CaD/mZYMP+loOrmZmXgd
         NmwBPE8sZdrcuJaSKX2V84OUbxg35rGeiWBqhwqulwR3916I226tgkbOF0wBICcUpN1+
         5dY2E62V25fOaBCRTyxDPLEM+GGQVTtuAC59Nwn5ORVoXn72jMzURgazgv7+uTJudEXf
         XeYu0FajdhxbcQvDER36d+i43DdN/NcIY6cmAVVBwUIe8J6EtipHhN7BnevJgiAUuR4a
         A9MA==
X-Forwarded-Encrypted: i=1; AL+hErEgod+mjI0nELcURB0lKk94c+o7IRR3xyZYP9Y37v9+skjtnVeVyli4QPrURrlsvGvF8g2tdw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyXIn/hsEt+KvuEQVG8iX/zrpYRIhOZNvdWWZ0YtVzDoQHf5/B
	Dn/JHoXCDAxz1vUMllw6Sg9o4BOKGqo8FFfAJe8SuLdb3/DcdtbK9IDZlQ3RPm48lI61NmNwxoQ
	KcfWopue5Uw==
X-Received: from qknvq6.prod.google.com ([2002:a05:620a:5586:b0:94b:a6:99d1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2946:b0:949:60f3:1cdc
 with SMTP id af79cd13be357-95629a30f11mr5068047685a.10.1798643449115; Wed, 30
 Dec 2026 07:10:49 -0800 (PST)
Date: Wed, 30 Dec 2026 10:10:48 -0500
In-Reply-To: <20261225110719.158631-1-shawnq1@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225110719.158631-1-shawnq1@163.com>
Message-ID: <willemb.21da9774c9810@google.com>
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, anthony.l.nguyen@intel.com
Cc: przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, Shawn Shao <shawnq1@163.com>
Content-Type: text/plain; charset="utf-8"

Shawn Shao wrote:
> A VF with RDMA client support can send VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP
> with a valid CEQ and v_idx=0. The vector check accepts zero, but the RDMA
> path computes the VPINT_LNKLSTN index with vector_id - 1. For VF 1 with four
> MSI-X vectors, unsigned underflow maps vector 0 to register 0x25008, the last
> LNKLSTN entry belonging to VF 0. A VF can therefore alter another VF's
> queue-list head while configuring or releasing an RDMA interrupt map.
> 
> Use VPINT_LNKLST0(vf_id) for vector 0 and retain the existing per-VF
> LNKLSTN stride for nonzero vectors. Apply the same mapping during configure
> and release. An isolated register model checks the accepted vector and both
> addresses; the i40e object builds successfully.
> 
> Fixes: e3219ce6a775 ("i40e: Add support for client interface for IWARP driver")
> 
> ---

This commit misses your Signed-off-by

pw-bot: cr
