Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625809;
	b=hLJFRebMHPvpZhoNH5wLFfnOFMl8gXP0vkLdQnWNwTo4w+c/4PZOSyPOxmP3vFkUN/sB
	 F76MUcBAOvSXqPIAOPncSbmZvWmzgEMHxG7VQFQ3qTNpWw9W4yNrFBShQh6193IixudIq
	 ECd/dTO5ML7xj/8MxyNtKrzPJRReH8lRJFpPrQH+qBUv89q/e6a6yqRLl3sKSxQDQJUry
	 Nwn/nVbd9ro0jdRuyIZQkUghxLDxWRmTfItJ9yv7aTqSK5ZHJmPsxHo7UWmRo424WQyWY
	 afkAel1A1sLPxHFzOjWEh654uaA4jJVbe8O11rgFlewFs5Nm4tl2OGoh6GVXHS4QQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
	b=eztDYRABSJTNNv++FVBGylgFZWurJPeNhxwWfxLcaR96qqiw/Jjx9NmyYIvQZ8F7r+Y/
	 dm/jfXvs53NmBEslBt0yWpHn84kqBjGdhwZwFxPqV07ub0N3JIrUXB39kukzJIbLx/vVp
	 0wxuSzDRAJ8FNcfpuEmXVFhn579uglg9ZWd0GihfBGff6UZzmxkzpCsw9BqmcWloAiPS2
	 1DwKs2TJUkYO0q9+2qKn8fTPfS2Y3STeUOIt+BcrEii0y14O1cExHRr4efuWVOEAfUp4E
	 Pbz38bV4EqymFXbL0WfSU6bQxChc5iXfVQY4nWOZK4gDgMhyBZF+rNpdDHDSoz2ipEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Yx61JH0P;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772D2606A681
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772D2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Yx61JH0P
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17323755ad.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625808; x=1798230608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
        b=Yx61JH0PF2bSteg6gIJa1ceJ4Ya2uDh0AGcjU4+iYOEqMCliLqJ7cCa17j3gJe4yup
         cg/RLDEu0imARlhzrWOOf0s7vyBgWAQOmcBb3Wt82G6r1zATKxxv49AotDU7JIM5SGVu
         5BmIgkmvFCP3KzvoYQlD/YUWwYJTycSvWL61FSvvxcNK4H9YTZ4Hf1KlSNISuXvoUsxU
         byBgfofPsIM0lr76OISSkm7rXYD6ZivDPSgJOxOf35+r1e6TGQ/QC+LDT4xpfG4PqjCX
         KO+pkbqqfbia/4OBHqrXa9vYSW7csSNve599GWkWeVid92R6Mr3HgUkf5CRIp7vSOI+s
         iBbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625808; x=1798230608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
        b=LpypOwfsEoI+jfr9rKbxJ9Gq1fqEVombHUWiZ+ailEp2NNtgUaymh68u1Rgj4RZOqt
         9PjGX8ervVr9P0wx1CnpCxn0NEsWgeUNYR5xX9vCSLbHEGy0+uV2GpeaQEhvk02UDdlZ
         yw6s8pVjd7lALRbPBg4xUFjSZdNuW9PVodBFbLpGQpXJPd2EybvU3owrKZ5nfd3zD9td
         jaABSsBGAiirVRmYmPjqNGIn6GM2KznrqnVsh29i1+dw4SU0/CsJRA7DUaA78bCUvE7e
         yBWjMyBtAWtz0lMP+o94Mu6PQ69tGQpfA8mFki2g+/xuU99upc/TrmBEh/O54rqQRgFE
         1E9A==
X-Gm-Message-State: AB4q+uGldZuJfZUo3CxlSNMS5bBMDt+Z7fvenk0cyuQwcfj5i5gW+sxF
	PDmPLhW1ZEwaoxFDe+76jTbeuS3HvMwm9WexsyWD0wx68vv1N0dxRidYZ+vz/n5RqDqRSZy8+Mn
	uVeOwnv53WQ==
X-Gm-Gg: AZFdTZfIe0M/Yt+HvkakVYBcwdCIMM8gq3pCH0FdPItIvH1zcfunl+zdTc992+TWhhC
	FQ3LDm7mdSkjxwkehSx5Hrn1QhF10gxgmSWKnLpZfq+EUCtVSOr3Gew0ppaNPZcSbbQmIblulKn
	Ysrs5Fc5nIxm7EUnUbEuE5wg92g4KlHOv8WuQpTfH/44t9HuOvfNHuTyM1JCHqqSQKL2meyS+Kz
	CEKWHhCWxhMG27UrPsAdCzdKmWW3A25SMZTaLxqFFHmX7Qmq70l9iA6pMMRumd+a0lZLRMy9jaN
	thEQ3wgeOa1BHJvbYK4AR5y1SJSeTeNonHAiOj3HZCpWtgoDR6B8pngoz3ZlZmI/0Jf6nxlZHTW
	cTDjPskoiLGuDFVQK06MFFAXT3fgjPYjLJ7k4T/YHnalHq9xxOUlEDDVwSBd5WS85StrkLwe94X
	EEcaW0ePuLyIObuKpb6yUKiXLoD6JAE7MB/bQ+9+kV4hJq2p3j29on224j08jyoCN0d+jednFT8
	1BajwT8FIR+BKaEfU1U+EFbgPtGkHybd03QTNOSP7XhV/mxMhTkHuydO3mKGg4Mb+WZ2ukHE7hu
	+Sa7GXYXv5Oae8Ik6VAnlFP1G8WoSSPLVs9+o9xWEQBrX1E1CGSRDhZ9DXKM7qFFznnaMxS9b8+
	aNSM4aE279HZxcNz6wMUcgxcKDCXokBrfHCM=
X-Received: by 2002:a17:903:3884:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f54926f11cmr57116835ad.61.1797625807792;
        Fri, 18 Dec 2026 12:30:07 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:07 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:00 -0700
Message-ID: <20261218202953.3275-17-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..d40aa660325ea 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

