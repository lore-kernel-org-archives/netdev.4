Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533029;
	b=ljxrvkcZA9te2K5wDPKZHgtdzZVZh4og8TQeD/0WKebfl1DPPWIyfv0mArGm3c9zsgH9
	 jIboUiyoVNDMl71QBcszhJ3HhS2Zr8ZnIo03SVJvtTFE6VH3Rux4ooumOR/mrPEjTFjuh
	 5vYh8ybuqE7UGWLYza5deoLL/8UA3VRZsDx+m0WPeD/Ibn9UoLxWo0yTpsG3fQY5je7cn
	 sN7vCgeHsoO3K0jAJblV2N+OtJ8bNts1igF5ts/qHbhPHSzK5NvA2nynl+g90C7+m2lkR
	 dU9cCFLqHf3jR0d4DfJoplUHEncgKizv5SMl8YhNv7BFzAg6UhFzF6FnDLV5U3T2teQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
	b=dHD29q4WuYK9E8yp10xyVw36PBNi8vgr6QfnYkLscnDI0eORn3lR+n6zWHszzoZww5qY
	 6Ho0h9YEr9Rj9Db4ZpYn9KPryysgIIU6jaROqJsnGHuxQt5NOxDopK4JGCx0Rg9fYyKNm
	 dJ//+nfwWtgI1nwZWC6IoAnTlwmqTptiXWrgPBaAUchSrT4dhI2lVYclyzy4L1P6fL7hX
	 V+UuNm5Cd5fzpW1Hxg2EBmlVObHuF7CWLcZ5Lp/WwTpTUAb7BgHX6X1hge3K2ZTmXlvz/
	 i9eg4dXXU0rbeo62i1aKuJCGSejZFhG9Y5K9b8DV3U5SH6Hd0uzo8Jmlxend3VXndQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=axCOVvQX;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF36A60A2606
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF36A60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=axCOVvQX
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so734430a91.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533028; x=1798137828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
        b=axCOVvQXvw6HOexJ+oZQO/WdER6OHrqb7bEXG2Hk0izp/CVJQ81rhUdHKXjuX7mvsD
         bK36taBEdyz/RNTh7v/hxDlNHwHmD4/BuO33D4Hes1p/CyqKHer/UOkpt41cF6hWNP3g
         OZIOBuleO1gkeLXnmyojN6rnVrWyt/sSjRuDqXTSLBYzDaYvV2pEM1UzJplZnVUP62uU
         DdCfAKZIgT2zih6KtCMgwIkqsfGYXYUnQcWDEjY9JfSY+uL6KzRpR7PYwqVCEhCrOgJA
         r2g/guYnF4we5GP0BdAo8Z4v36YEvqr/u0ogoeCrwqSTsuiZXT4Mads9gaeFNikt47Mt
         jfbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533028; x=1798137828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
        b=ttnW17F4a/N9Y1KUvs6Qgt3kDZl2hs6EGj9vm2HvExjC/AdX6JN897gLKJhy5v8YMb
         ibPbkGjPG6+ABA0rMt9RlGBWBg8v69SSMl0R99Rueg6hWiJwXmyHpQihFowSXNEPGa+y
         rPmOWvhSzGh7x/ZdmIu9FyrKn+mUTfyfER3Dl7zCsV3IoorT+syWIAWs01cu8ZPyV1p5
         bklyNFteNgxpbC70wVLi+36+cs6DjT5w89K96uxfYAYwr+kLp1U8kNZt4X2I/dSkLY+P
         WjWQb870ATg7xeVKHuTmQapD8ezRTHqbBlfaBZYjsO3qrzeivdE/iMOQ8XFvg5Gcw5We
         mKsg==
X-Gm-Message-State: AB4q+uGw9wJLuUENu4+fKR/Lv5WclN+On0FrpCHpxViBMH7FVmf58mu+
	3/MhFW5rwuiqlXFSpjL0841q71pew2RoSGqUqnvN7+TIws5WfDEatJpZK8+hb73BFnFWUOiLMOw
	BEl3tl2JLYQ==
X-Gm-Gg: AZFdTZeBwhRw7G9XIvFPraGa90IKtE2olHuTSMjr2NpdD3qMfwTXgV36q2L3sC4Pcmm
	jPTOVBdUzRlk0BpGEZFkPr4bLuk/ptLyXxJWH9Dxz3026kgmWSAlu3Lzewx3kADBCJpEqp5/May
	GTr+tBUoHfHCHVY0y3eJ/+gTA67yseEgmg42nTRYIddsaN+VpdIK4nP2/J3AVbrCfgzEKFaLNe9
	S/kCXWHnO/HqFLvsZNFFZZsCQlh9+HGDZ51fibJQpoR36pkcoxuajvTpOV9zC29ZgAN+bJVV7jk
	RezyEZm2t0xWtb7UHgXWAyx+MO/j8u5mm4eUb7vVErxuAWAZXoGCt3mIBbC3qhGajvQIWgaDp7a
	pI3o0mh7+UYgRO5QV/IShSOwGQTM7JomKjC3kMNSSvmGpbxwTNC00WcbwjC+DAmrpWdlg7NldUF
	NKbR/+81/3CaK+Iz54Z6gXfQvFAUu5RKKRo7iCwDoiMxCEbukWlbLuHI3xL4LQEHdCIP+BbuWqt
	/uKCbnej6gv0UPHRSACP/o1uYC9SPkn3pQXzSnEDiT0BO2erQnHpEFtg8F+9LzkCmvmf8RiWYoC
	wkCX0HAuMXznUc9eJfTo+r/OzeS7B/S5R0mJ+vzgh1EaE5d10Q4fgmSWSagrxsVNL57xHMd+Bqf
	oN1EDw4S1Aww=
X-Received: by 2002:a17:90b:590f:b0:3b9:5ccb:6b50 with SMTP id 98e67ed59e1d1-3b9702a1dc6mr2102213a91.58.1797533028395;
        Thu, 17 Dec 2026 10:43:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:48 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:24 -0700
Message-ID: <20261217184316.28888-18-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..d25e6d7cd1ee 100644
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

