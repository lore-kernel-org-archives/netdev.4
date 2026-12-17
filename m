Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533021;
	b=YNDPzr3Tc4tj54cbGZ3sCkgbZbCkvpqOFIzwZy620OwEmmbnQcRa+aubiF0HcHPokvj6
	 R4GorhcWBRA7bNIoQ3YUAYSIaON0CeDP9QMxAHQq2pBco3AIFkRQ6Re1exllwXYin1CrJ
	 JLzDrH57HnIjQl3q3eNM6gvwULGzVD1wEnHxBlQE1tECgHxWb1zHWtuIuMyrbIOFIwrrD
	 D+R7sfbmRyNzivDFoz/gZF/mZ2sj3W6nq+V4vdUbVs4s0c3pU5LGxjK4r7nSfJzWwezh9
	 VYAtTDHtDMPN1K0qJBh8nOOWMLbbc/oxmQt4N4R402iqzIlqzlyUvwGHKIy3wPb9lOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
	b=CkW8lNYdvnYkt7AlRuOi8Fut/XRHgX5SAokdtLlrhaSNtEFUaoRrX0+x+4JR4A+lp0OF
	 rXbd/TsO55HmeeK+yyBhYGokXAfEnZlLg4ejZF04k7L6nDvW7/80sSuMf2mealcVU8kEe
	 dKE+FX8+p7ZhaPmQOJgZwMkJ1lshaJ1E12VGPvR7aDUDb0cM18zCQh4KWogvCMnE04vlI
	 /q630vnkJaatA3PsCr6WKtYhkKTaOFujLMo08ue8IenRlUzJxNwH+0XrecemJ6Y73RXdP
	 ilIHRgRNq3Sky1yHx8bGsVd1CFB4PyLC7fTso6ia4B9su0AhQLnRU6Oxt/okfYGKu0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=RNIHXFGI;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3BD606A332
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3BD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=RNIHXFGI
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so675031a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533021; x=1798137821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
        b=RNIHXFGIruF/1md/7e4Qc1IL8wYp09bzd7pu2893OfAvfRSFKpwqHiQ6zl93Utz6lW
         QdH/EAneh/z8d911hf9S1OfUDJRoRyp4fF0pPTyE7gPMiazg3iWKZz4VVSve3T9Zq1zu
         2yDUvUdYsMaR/ClotnUrP5qkCR0z/OXVd5uzZbgmmHHmV2GYDpJKnE7Gr9cvjavc52ps
         PGOH1tbITlhF00hlfNt685g2iQHt2RXaKFMOYxrriCQhjqSOR4/ubW3nYw/BcsXV/B3k
         qpiMpcfAMwIT0E4du0PMIK6cpcDoeTKklMULa0WD9cB6OnMhu5guUSSWyRns8IISiwzk
         luwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533021; x=1798137821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
        b=SZ9K+yqqnEnnM2AHAHos0aq0ZDhCzwAdUuE1HrmcZ5ywJQrsbE0BmXbZEUwrG9PbiW
         pLj1taQMeM8LwOHNtUqVwf/Pa2yFPfiqTIIDGPDzbzCN0p3yR1W/VAp4htatwVPe8BOo
         mfmWgoifRsIVoNexqfO/Xm2Ebi/UQ+8JK5brzLcsILwNq4ndcJu7frLU3SR31EM6Qvr/
         tzx3/qQRCmysUgMurdie7vfJO4cen4aL8eiMu10xGelMOUFpBWeeAd/USK7QtcN0jVfx
         pWdnroTkeFllaKTCitQX2pYwn+aTvrp5dZtN0ryM6PoP/ee73oGeAxMPJJmSerN1BcoM
         wg6A==
X-Gm-Message-State: AB4q+uFOVvUlT+XheyP317+Q33ViG6Wf0+4BsDQgrWUVsHUSLXAr1n3a
	o0wPQ3+UBBmIINCV4HdpkPEUSvFJmzkjwrhGvk4pAzoeF4ulMCKrCa1LYxnQyzvS55MIN6AaSO3
	FhsoGpVqPGA==
X-Gm-Gg: AZFdTZdqevk0SZyWM51HgWTYFpv5P74qbnF2pfGOLFmziePgZnBr5ma/6RhcjO/b90Q
	URZHnrkD5uEUBTIz55nOb1kpN/6GNLF9EwyCDzavRBz3Y8Ptycx3RpCAverzUwJHQC32FywiPBe
	Feho5u7Amdx3EgRA54SoaK6wCNFqUPu1neK5wbymVYWUKeEtty4c6Jx8nAF+UrqVA0hIXIBagzD
	ZFtRh2ro+68AgEpO//D+8XaBlKNQuW9vzpg47KZPySaltyLLPArXo3N0BXhg0MLVDY7xPHEobFn
	30NrGeNxC1UAIqqigx3rNytRcUZZuAWvNQ1IuRAfsL12LaGTshi8xFJ0YEiI9HWDBx3orzjDyfk
	uzqOlpVP+GLgBjdFUpKelDggXzO0wxYLuuX996NtCcWNZhWZQNiA+fgVc58+bE530eJ/1Nx0OUZ
	51S6+6odYE8TNJg9rTjCLzz5L47bJH2hA956chPLQf6AE1G2kHrmHetPwvq2Jc9JCT88Y2tppxM
	bjTQrHn4ttywLjAXd5GnYmwtzSEX7BmU5tJBUDNvneHkbpXCT6g4y/FSkBRLWS8t8hwM84xaqYi
	ERLL53jCjOrAquM7Q7LoKlDu4rcoKfA2o3ElauT8GHbBZygfxZvyDdST3ID3lCQNcFxsZbj5V6t
	2QYD4F08JX7BD
X-Received: by 2002:a17:90b:540c:b0:3b9:7cd0:2ec4 with SMTP id 98e67ed59e1d1-3b97cd03645mr1379499a91.23.1797533020897;
        Thu, 17 Dec 2026 10:43:40 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:40 -0800 (PST)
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
Subject: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Thu, 17 Dec 2026 11:43:18 -0700
Message-ID: <20261217184316.28888-12-gsmecher@t0.technology>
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..ce56fb32bcb9 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

