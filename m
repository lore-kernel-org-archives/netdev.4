Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625809;
	b=JAZJxPcx8L28646kiZnco9FfhVfgTKIXrzXNxH9feN2JlPOBjqOhkaGdBT/f0NnuRnVn
	 OQ0o5AazIBI+z8NiJ5ge7F0ZKIK+Be2TvvDIh0q4M+xecn2NWcUYTQo18BW9BsUA2wVKi
	 1WacEE0bhsCWiqOHy3WEsWtQ2B1t1YaWPxX7TTHhm9BMzukD6pb6ivNb/f7R6XY3wQttL
	 rdDOiHNJAoE+1XSR7BkIuaaopNdhFN82FT3tvUDsY9vraFvhtjbDq0c5R8p12F97lvJec
	 U+nSxL/kz29GxGWzwaPIrqHMs/QB8koybf9cCgnGLPnSV8/F6O6yYPFl3eiuB9whMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	b=qPR6iTsz8/7x/AzEZdSZeVyi3DDIV2pbyTV9FW/YqonlugTvB/P/Izhv6yk6O4duovpg
	 XIx+CxOP99HRUyra3txFzdzDFePufNljtzNeBiz6F76SMBdSEzZk5KQ/nAH0PDyasT2sx
	 YamVYmvXMau7dF9RFVEK4o58lnZJGKf6JSpNy/BJo4PIryNT/bKt78EfIFDJtJW1MbWmm
	 Am93mMRluqKre7YZTKSdl6hsMhAFVjb1e9TSP7hk5Bc2TWmwMKhqT1mVQBGJ1aBz/JXMb
	 DWyiAmxW6BCEwGkxyqMsvyX03PR5Vt3miVjSlobM2RWTHykR1HClBXTfwL4wJggkMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="LD/YNpiy";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D88606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=LD/YNpiy
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f52b18e6d0so11858105ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625809; x=1798230609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=LD/YNpiy+gbxsp0n9qrCKjEMlZTxK6cERXGnPOMYfmvVR4CAZICO2rtvBkOu6J1kGZ
         am8JO39UNV5ccpVAGF2iJiPjTyjGhwhcC6w/SUYNG5o1dxqDscNHXqGf2Bs/URjDK8uH
         FxEQrSwtfwL2xhym3Gx93YyLy+UGrNYeMO6isnX9kr7m1AQo/22lp8Zwf0GVic8pb4Ko
         TuCPsXvyFtwPNbFNwbdQs45UF5vcQMEtxzjp65heBpxd9W2ttylfYo3xpZPNp0iiqat2
         LVQkaCIL2rWXKA1PIRfAmNEbX/TxqKFgvVkizIRfWyYs2zjBTMr/+ZbpeXoOvDbSwD00
         NASA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625809; x=1798230609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=N0pXkcUDivtgNDQ7yNnDKYLkYe35rbeGl6h3JZrNhUqYb9vG+SJWZ34T2/g21fuK6c
         ner4k8Sgyuor0YSkPDprqzjiney1amkQtvKSui25paXfnR1u7XiwWr5TNce85kVvbA2o
         ssRyqd5dS2edgGNzvBlp5VQPUBbWcscHMvFGGzunz2Qy5+zJtpBauv4bRAsZjT5SK4ku
         CR24ss+DTAzQF9e81loziJIaP7hIls6C+JnA/Yr2k9hgQ3BRbbBbk6lzwnNIw4vR7FdH
         hF5mUY5gfvNsPg+hYaGV9UBucPNThzVG9APInl18XQYZM7t20e+pCjiRhGGf7DcrrftB
         5XRg==
X-Gm-Message-State: AB4q+uE3Yu52UQmrxmh44K/A1M+2aR3S2EbCFJIT+G56JHo0N9gbu8xm
	MmIWLKS8aiOkdLLBeJYnkab0SRyPCtGJA/10CABrqJJJge2ya1XubgPkmeXkAb73kOD6MWWuI9b
	JSnsC7dtJJQ==
X-Gm-Gg: AZFdTZeZ2YADfZzSa0024ltPlx2hfqzBfK0rT79xgSTWpr5o7MkKlx9E5s5xOL4nNzn
	Ycd9BIiZWLJNHc2VMq4mqr5b73++ZNL7kngpGZzYZ2X+sa6iLFwl6kFi1is5d02/UN5kMWlEVr9
	LacWHEKBYdSqhHY58HPO8H8b+rNayG2NUig9jkYpMlEdZHL3O/pPBx+Fiyn0QYh8kQSIcnPMIGB
	QE9n+fJoAAS24kmD2zozTsNvn+9L6rtfQdEE7C7Uwhgq9uCvhVHPjJl6MShQmExYUWjqhRP8RQT
	W+++3KLDwd5M4FbrmwBgwIxlixpHUPIDLRO75pCQ17wfzvyEQPGdFoH2Dlyi6XHYAyst9CQNsyy
	Psf7CjFmSRCyBcBp82iRcThtAopf+G06yozHK86jIsOaZWCjw+895Edv81P7EeMV8ZSwDopo3Ce
	O7mzdNB6RcsBHZF/H/iul+FRxqlDo76WE4JEbhwaH+ckJ6XeaXTlRBvlkCR8F7ACENj8Sspfh4t
	hCMaIZSL63mmt0YFjeDdgUhEZH3jRDUthSxwg5FYTzzpQkmX/yALRRh8eP9m8Fc0L1aFfZfcw9q
	OpNfYiODOJ6b0+TqEAZnWmWp8dwiCStoLs9jM++stwnFyYZF38JY6Xlaf8w8UJQ2m3T2O8i8DuE
	TDITTtmjqI8skww==
X-Received: by 2002:a17:903:1a83:b0:2f4:992b:dbcf with SMTP id d9443c01a7336-2f5492754c8mr57402905ad.52.1797625808991;
        Fri, 18 Dec 2026 12:30:08 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:08 -0800 (PST)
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
Subject: [PATCH net v3 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:01 -0700
Message-ID: <20261218202953.3275-18-gsmecher@t0.technology>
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

