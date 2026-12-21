Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878395;
	b=uVzrNI1DtJdtudYoXt9db4DiAtG1bJvjpoFkWio9dzbovx7WPJkmcqw6AZcnLW6qVNLD
	 J4V08brnOQRUg+cxmjeIuFowKDW2LTxyh4/BW+2GOrFbW9ISBEiljDGs8YJx0IiulCO5f
	 usIZqe4elvhSRylVazetJxPoVsmmBf6Q8Cj8OKvGozJVHh9AVha/Xljvu6zkxb+KpbYpd
	 GEKQ3LAoHrYvCB9bb1hvA6J0pQUiJTK2ksjw6Mu1gbS0VUXh21gdUDyskUyavEwEfqQgj
	 lsfquL61YJ/Bwkp1yC2G0ENl1roXwhEEb8/t/tf6FGXkHiralLCOTJYP7CqOEb3jpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	b=bk46N2lZXhsDOFm8ciLsjIr8RdKSgEUNnAUkaMWpjeSAOa0bsmWeWUMHCxekAqK7jKJP
	 rfQlC5zk7t4B1Ju57SQYYALN82QZO6+rftSDQXe0pTh0AhvdBOM4+sfkdt0P7tz5Ab3qZ
	 71b+6hgYxA2fXYJvjx6BG6JYD7HMMPLt5MD8dHpZMuKE8f76aN5awB6nfCAd2KNoplzn2
	 NiIneWDL3499de5ZOHErv5+320eg7HV6HngqKt4m05rxrBB6xEFnIVF2Q5Zd2Ekl4QSRA
	 fiNme7Dk1zWd4vsaav20KLChbeJQfW9rtYGfvAZS133QY/UFqKbdpTjQ5+iIETfT1NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=IUr5LLQs;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6E260839EC
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6E260839EC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=IUr5LLQs
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso12799b3a.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878395; x=1798483195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=IUr5LLQsRJ1yvXQgon7/XHkkQPGzlGSONKpLbW7SKSfE91HWH5kZUYFKmrwKqA6JtC
         XGBZw2yUrm2b0N/hrHgII9wcpGGq5XeA3zs8Q+zJvQk/F5jbgZVF+x5vJuGQl6Z4PLvL
         lXfFy70i4ziGZGVGEXhrsg4Pv/RirvRfsAiGgTfbPhiMT3TIOhfj4uFNF2cpKRHOzlZh
         VRJCISEXyyZaS3V7i+1HrJGGoBKe+t0ZUlmjnH8NA4MoQr00FbmM9LlpB6nYXvvOBBFG
         XyT2DybJxh4Z3TndtLO2bh8qyDDS+PXDJz2/Npy2vj8ir/IZ+zZydlxgSwVzIXeA7OsI
         ZQCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878395; x=1798483195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=ecbtcAUFlaNqu/1Q5PdAhXeI+O8TP62AyNFZX8QTJ79ZKA27Qvtsc0K++IDLK81ViY
         KicNH+xtCaCroQb+vU7UjTFb3ESZdUHXZy+yawbxPzoYXxw3g7icSIcyx5MDPp1xcBQL
         egBMuqIvii2o7pc3qPXkYJC2VF/QTDwTNkKfDsI6uhqrg6W8Kang5Dvk/F4ZLqTaGHFz
         nYp0qAJO3MOqu0GhguPrCCgBrvHH/WMkTc7T0P/QgZkGod8Y4vd5TkwIxALOLh9hmwFd
         Eok5IO4/yDyUNSP2nwEVbpPiRwhbxiHd07OhWJ227+W3W8PdjyAYxnKF1sa/S7jiqG1w
         Zzcg==
X-Gm-Message-State: AB4q+uFksep/EwT5azEFNzC4LjUDWCxyMRW4b1R2zc2LEXX6O46LMm1F
	57bsOKu1QznbYnRaFrzfECyJmGFdmXn/EDJQm3mBOBi8hWCAbS0pf+iDGeLF3SamxwBM9kLJTFj
	J33uUTOSmkw==
X-Gm-Gg: AZFdTZcJfmF/3kSBYPXLnh4iSiGlKSIyGVE3sHS6AVTmRirim/8W/YrrR+3iVQD6nmY
	q9Ga/whcezsgGk7EJaCvIWLUGpxBzDRsoZ190UVpDzMI7EwkjFreyjqElHiwrR220d3LCqY2Wsm
	YODoeduLEhbNCtVBvLIIMlYux5CLYkiL0sOuH6t4L8PQyaGBFAriRsWCoMhzJa71UoFKUNU+hO2
	FDLUmh6dP0CVKkNUgAVBKPf9ZYmO6GIDe73fC+zZ2dOBVLNWV17Mv9e1bFCqloCYw0DKc4SyNwQ
	U8+/7OhzTdXCtUS3gc/uk4F0y3n5RHm0Zqk+3L0s044JsdiyAuto+b2+VBjEL6Vdgv/tWgKr+4a
	2Jo9A0w7tyxtTeojnHPY53ViTcXDLDP3Q+jHE9QVX/Y1vtRDZ3lVfzcD1iguhveVE3Ue13Cs+uC
	F/n+vUC12pxle4Hfz2u+4ad+2VQ8DXzKkpRe6RxO4Fo+AyodVGzOIeUu+iliswGls3eljs8tvsB
	dEJAoW5gLqFV3yT45jBX1HsoRHmIeqe0Dki88jRlXOZnWJdP5XP/SRdYaqXHwZ3Wx5P2JOu6Nrt
	PRlL6KywpW93qS32GDHstF5/w9aSy/sFm0NzZuFod0BxDkz6LC5KXUtp3SMZuEe6+mRMLkquvub
	hsUqlXJ1iJ3K2CQ==
X-Received: by 2002:a05:6a00:2193:b0:8f2:3cc7:2ded with SMTP id d2e1a72fcca58-8f26f646621mr452009b3a.15.1797878394684;
        Mon, 21 Dec 2026 10:39:54 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:54 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:35 -0700
Message-ID: <20261221183927.15351-18-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc67..d25e6d7cd1ee5 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

