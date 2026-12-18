Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585708;
	b=EQ6yZ+fV/fwX1yPWpcnFgMqF1094ggHvHFP8hCKGbpVpNv2MHiy4+1u7FS3EubliLOmh
	 BpV3DOsmIZ8kkCbdyyP9SgOD9l1lWpiX2ks5VAFnjbHC81xGDbAToMPcER7KDCs4k8lmp
	 3tl7acxsUph8r/bdRGvMb+9MlFeFc95RJIbO8keMk96a+/D/Z0x8R4RuqZB16m1IgkSMw
	 Hc8FZF5biATkgIsB7XltjXMuOphB8EjYqUZhR8GzMIvKuZ2l7K53BaZtyk9kU6W8ArAOS
	 kL99EYy4LbWJk7ktzYbQd+qvTh1gYiV+mxXiA6wxlSP41o432iOEKIkcLK4uOer7tqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NkKY70tBdl7sLaQC7jp3ABmhTHpfvqTwV201aqBhSMo=;
	b=g90dHIbLarpXLsKvmqDEzwrnuqyinz4iVQZ0D886sZ+CoLx2TK3UJClsyVG4AfS0iR0V
	 S8qIdnAyPRy71WLPDp+V/0b8G/sg3g6InXOpw4RMP1M93GXxih143AV2F3BSRjYYTVA7P
	 ywpepWyjHbGcEFEVxtrEfUvPGuzvIGZEY1+0ZYl7G4gXc0uBxKGaw/S67J0GNb66fjL2W
	 04vg2U4k7ojOxNLxc+sutv2fKM7RkC1nZFfogLQSnaz3Qc9wufr7NZ8C6izWx8Vj5TMfA
	 ni0aKA55eaUzf8g45WaWMkIwnsgNgebFIgakj5luwVr5ZiDeM82VxyIVWL70LYxxbkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MTqUKg0i;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298B2606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MTqUKg0i
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2010729a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585706; x=1798190506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NkKY70tBdl7sLaQC7jp3ABmhTHpfvqTwV201aqBhSMo=;
        b=MTqUKg0i6lofx9jwjz8Rjfo8xahQ/RflNnYBV+j1kdvlk9ktnbUFUcBeClt6VZAL1e
         D9Om3+cdIxnDlrRDuxg/bk+Hm/VqZFHog7VeZhozkalTh0jgK1x7Vy3tAIIQr2d6UJK3
         uMGl9oK4r+3f56gmmFnu4eAMLa8zQkQDb8OWEGr7S0tW1TRRSs3l6vexBGJFOrvRPnjR
         8fEtWOHZPZQd0blFtt7zKB5kVVkPOr2Kbxia0w+cLaUXrYwUhNm58+V77TLkEfZ3wFRk
         8ObDeLm0fDLDO78Ge2bzjmoHR1eYicYIPPc9HyEjE/7U+yrXuaDHpK0wJ0w/tpsgrGCR
         i/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585706; x=1798190506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkKY70tBdl7sLaQC7jp3ABmhTHpfvqTwV201aqBhSMo=;
        b=lDvKrxl5x6NqPmiVosN4FDub4IQOfwjFP6BFUHio33RSIRsxYoz2XN4/nP5Jlv2xuH
         mlNaXalon1ZsWcAGZbchVs6w2ttaba2hpMI7JRmrEvBrT2FdO/Z/WICFETl7lBo0Cpcs
         cINPUE7xSY6LXi/LzcHOzwg8WPanCjBKNoUOtG0em3VeOeFNRSn03gU6AeMAnzgmJzFG
         2zHLDmMqNUYG3zfQEPZwsSE2Q9JRdMv0/WAByWXYTcAL6ouedO7+H0YuTMjz4oyd4xot
         RX10T7B/GOnfGV5lzCYrMjxgdxwEQU7EqMHA3LjNu9NX9tmqVR7UCfFNHJMNknhgrcJz
         DLBA==
X-Forwarded-Encrypted: i=1; AL+hErFlFA9vzhaC0ME17ZX9CQAxMoOXNUdR78s/9q+zXeuKMuj78r6M/zJURK3G11t/NbhG4KoR94g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbUBSqs/TUbd/RtE4RL1SQzJX0A7nxwuFazfmSGnLnCN0P+xNX
	fLl+eZgCF/gFfQiOUfl5wQLAw+F+iDWUEYcTaF0wiIDVPMww21sxNuhrxvsZ8b9c1g==
X-Gm-Gg: AZFdTZcRYCTjzKeQnyaQaGGajl0ZVmZ0ur0BDGr7vai1yD1vHN3lUA6MxBiVKTIzrzX
	eO5EmhmaReuYtJQcthT9RXs5y8nIk9nHJa+QTCU78k4XEUuzRzhyPU5tg0vPN3Q2Yxr/Aq3b2KN
	z3KOZuXWmqkWwKYbqmsG9I4xN4vlgQKKwCQSSccsBoLoXmX8ruL4ufFcMT4T9FDpueTVgvcfQcP
	p5dOfowtQdIRiGbANQa/ckWJxtTpE+RRjslngxOyz0yPu2fuoO8fbnE4va0DsRLe85UokGgMdQO
	+MSoqJWVJshK1C7CL2v//RC8KIQpz0+bWkEJjqbdaemopjh69XYyvLpHfPJDihrr7n0xOhF3Dh2
	pD2K7M+v48Rx9Csfh0SAgaRo5knA4IIiD59oxSBqPKKomJUjJyQhHNEXWU7pr/ShNKDmUCkrvI3
	tP1Eqiee/MPj/vM6ii92F5ecXErWP8MXXB9yxk/afXq7hypKBntZTshwacyTT2iTfBX7TzRNmAF
	4wiHtDHN39yapnvW0UHNqjPMsczHpvolMPQUSfEbTABneC28SuzbcZeT+3iy3K3068szkwBu/Vu
	GJ6+IsxHpDk3wJNicaXtUBHGHv43/y0CPLeDfdPmUuOdklD808kgaRGLfvi6qWI7tSY0YT3v46x
	9iEuHQhQ3Tme7+min52d394qMCybQv6JLqtgN0dF+UgrnwBRuNlJWbzfl2CWoQ6oA9gJtgwW/YX
	7DA4x/QKc5KWV5njSrGaSPtwi78kjLNBpT+0oobbN5xOp98fKMK7ikHjVMu3t+t2YEKUruZD42S
	x7+SQi8lelBEyFmxJm0YH2H3BUhxJJzONAc/W+g7WU6/sHNZ7y/JYvBnzeOTj11txWUMQ4EH0DJ
	Ka29KnsCOG1S+iM7AFAIYB2EzhzFW7v8pZlfp/r5wIQYzr9cu/AQAfgScwz3UBXW
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id 4fb4d7f45d1cf-6cb340f682amr2906368a12.8.1797585706224;
        Fri, 18 Dec 2026 01:21:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3082911a12.1.2026.12.18.01.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev-bot+sashiko@kernel.org,
	andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	razor@blackwall.org,
	idosch@nvidia.com,
	alvin.sipraga@analog.com,
	f.fainelli@gmail.com,
	tobias@waldekranz.com,
	linusw@kernel.org,
	paweldembicki@gmail.com
Subject: Re: [PATCH net v4 3/3] net: dsa: forward a marked frame only while its port is in a bridge
Date: Fri, 18 Dec 2026 10:21:46 +0100
Message-ID: <20261218092146.1668877-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.1cd99436bd20c@google.com>
References: <20261206092438.95580-4-julius@bairaktaris.de> <179686241175.3148.9713262205629675693@kernel.org> <willemb.1cd99436bd20c@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 21:37:25 -0500, Willem de Bruijn wrote:
> > The single copy then goes only to the port the bridge picked. Would the
> > other ports of the bridge stop getting the host's broadcast, multicast
> > and unknown unicast frames, such as ARP requests and IPv6 ND?

Yes. In QEMU, with dsa_loop given the dsa tagger and TX forwarding
offload without bridge numbers, 20 broadcasts from a bridge with two
dsa_loop ports went out as FROM_CPU to one of the ports with v4, and as
FORWARD for device 0 on net-next, in 3 boots each.

> > This patch carries Fixes: tags and is likely to be backported. Could the
> > companion change be part of the same series? It would grant TX forwarding
> > offload only when bridge.num != 0, either in mv88e6xxx_port_bridge_join()
> > or in dsa_port_bridge_join().
>
> Please respond to this Sashiko finding.

v5 adds it as patch 3, in dsa_port_bridge_join(), so it holds for every
driver: DSA grants TX forwarding offload only for a bridge that has a
number, as it did until commit 857fdd74fb38 ("net: dsa: eliminate
dsa_switch_ops :: port_bridge_tx_fwd_{,un}offload"). The bridge then
sends one unmarked copy per port, and in the same setup each port gets
all 20 broadcasts as FROM_CPU. The series now goes to net-next, with
the commits the bugs go back to named in the messages instead of Fixes
tags.

v5: https://lore.kernel.org/all/20261218091219.1546567-1-julius@bairaktaris.de/

pw-bot: cr

Julius
