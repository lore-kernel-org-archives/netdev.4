Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976771;
	b=aVVRjL7Wka7Vnq3hFPFPROq/j4i7Wq3ZwuXRAHCn9C6M9t5u7E/LB6gOK5ZRDyqE74x0
	 D2TzVLdsbNryDNAdO6vLhT3ndAvDlKSlL6nQ2N4KmoGEj1ufPJ2tJYrKp5fCJSXQCMHqf
	 iJIvnNIlDR01DQLSFehJiWy1N613W0r6X/GQJWvs1olHHlKXrhwneoos1KyafBjV+9A0d
	 ycB3A3ubHs2sr950kNe7s6fnbuxu4KxTVh6nijNBTT+T80YfsUuq/jR6hOBfZqivh4L9I
	 Rq1PR1ysPOqoGhRnn4hKZErS/BZw+BdKrXbS1gbn1+/QvV/XnLs7iqdmAyIhZwrTHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6GZvB9ICT3elsUmpWfHpHKL/XbTCvDGRZekw17YxgOc=;
	b=1zNPN4S5a/HartI1HHBMq53sMKx9ZB7Zwe4ZSNNDoCLxLGE0lEXu+an7NjJMQCUQ2yoW
	 FFSO677bhWv7mXPRCKJwlvpr0mYqlJBuaSh3IeRLNgUAnfV09RKaVqGkVlhJiS1g662G5
	 sAc5IMweSh4FbETR2ROLifFbWVccVIULD+kF3DAI2qS05+qFRoBz9TWIcNABF9KCpGmo4
	 mirlMi6NaYc1d1NP+mAWdwKjXuOMd74BMD3OUW6yJYxb4jf7YKyBDO23aK4faDIFks5np
	 8cfa1uN3ikVtB3dLW0DPbaZDMoo/u/VDVRcFvmU+a4LVzTb9/UffOZ7Nwxv4k6NLX6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRfF5QXI;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07C7606A33E
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 18:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07C7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRfF5QXI
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-3117f9b9e64so913158eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 10:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795976770; x=1796581570; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6GZvB9ICT3elsUmpWfHpHKL/XbTCvDGRZekw17YxgOc=;
        b=cRfF5QXIJmGYvEAuqpRsXvMFv2BrjvYCyVDtitah23id+RftrnOiXPxFyinh2TC7QY
         Q6L1PoJ/IwOUoQyRMkwY0fqtmjC/+JWxpDr+gunJHIcqD+t6awAqNuN726U9hLzvO1Xj
         U6qW6WAIQ2cvovKy6U6FsO466E3ueJmukszgq0jkezjQe4ry3aWrJhiE6dDl4XxLAvTB
         s36y78j/38tsOVszI0PGbg8G9JzS4fGRjnbqzLPAlT0v2eFEyeCiymS0MFA3bhbnys7q
         a4yZB3XAT3yG28wxi3nGxyCBCi9htPXh4Y9dPbRCXD78MFMXPT55kY1PaZz7Zzq8J+Nf
         H4+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795976770; x=1796581570;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GZvB9ICT3elsUmpWfHpHKL/XbTCvDGRZekw17YxgOc=;
        b=KyCFZBPX4StadrK7L5Cff3ki6sb4DR3BqDHk6NTKUlpSLmBkrIHLGj3yY7ud2T/D04
         Lmft6hq0elpGd6v+4ls0vGAi8GmtEWSANFJJqqpXrSO2rQbYlPcqXxANJDWo1o6ORCLp
         D4rgzjTH9I5hqAzE8znnCKzJsrJ6jxdHujcl0bZF9iSH63nqn4KjcW7L6Ytl/ZDivVdu
         NsHmaxS7UF8+mlS6/aRUq7P9E4QSlN3Ozt3ZEYyWV9eKSpo3Y7KGgEk+eR6AKOK4MSkD
         VizEgrVv0E8fIhllzALVQxJ8q552Gw9f6Xgtl5hZewd3gQpaMebSOl5xb1UO+aU3WaRg
         Vlbw==
X-Gm-Message-State: APuU4Z8+SuvxF3dIKBr590WsVtET/Hs0Y1WgBEkjw3Oy+lzI9cfjJQTh
	H+V7nagrb+fbGk9Cn6buk+f+5TDZpkrlGwoLPDWargITIvMaOWVcNMvf
X-Gm-Gg: AZFdTZeJcswt0inAx6XeLOwQCxwSGuMxgIpPaASHRQiP5nTwI45OucVlCWjcxLKq0XD
	p7mhwdXcCQxeBcL8x26F+I0aNPzwEyfOEcaplh/Zk7BOgqpATOwQpKOPgHWZ/WfAm/8n81Zdmbz
	dpZkGCjbgtEsOdSJ0HW+/qlg0C2AYEKA+4ki9/QX/JgLp/IRe+SJCLpXmJ6kRWo5cPBcQRujuEQ
	RIqAbi6/cwx60FFU+Z/pUajyNDQ6Wf7kwGhSU0DUjZQ6lspSFhuPPOGyukXswer/1TXiuNaTbjW
	55azMmRG9K3oKUr3m3V19MIH+7dHYgoPpQ2/m9uSTOogbH3he4QNQmvMtrQ3H9HDm8poxklyvMr
	00u8UFgBncv6LC3OicNuwqkv04mprjZVoqMNAnreHKZP6PX9X4kT4udDDTnJV8u6fPIbnsG+xRA
	QfQY/bGp3LfvPHVXpMVL4i62sG/JXCe04StERIwyTn+j2MNtO5fUKhJamUCHyko+Bs8W6ewHvjG
	eGwBjDgxQ2wW4J3DKiMBSZ4PZrYsE+LFaYoaKSjuCp39c/VFGytLXbu165QMy/+yhxlBOIzqnFR
	FqclcDajW/Dc2aL8r1N/PJU=
X-Received: by 2002:a05:701b:4551:20b0:1a9:4d51:8c33 with SMTP id a92af1059eb24-1b5569167b4mr28193236c88.18.1795976769769;
        Sun, 29 Nov 2026 10:26:09 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:69::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm65845225c88.4.2026.11.29.10.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:26:09 -0800 (PST)
Date: Sun, 29 Nov 2026 10:25:37 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, ncardwell@google.com, kuniyu@google.com, 
	alice.kernel@fastmail.im, wang.zhan@smartx.com, marcelo.leitner@gmail.com, 
	lucien.xin@gmail.com, linux-sctp@vger.kernel.org, dsahern@kernel.org, 
	steffen.klassert@secunet.com, nbd@nbd.name
Subject: Re: [PATCH net 0/3] net: gso: segment length of encapsulated GSO
 packets
Message-ID: <awxt7Y-N-qnXUfIS@devvm16445.scu0.facebook.com>
References: <cover.1795884313.git.julius@bairaktaris.de>
 <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
 <20261129112925.1451886-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129112925.1451886-1-julius@bairaktaris.de>

On 11/29, Julius Bairaktaris wrote:
> On 11/28, Stanislav Fomichev wrote:
> > This seems to be making gre tests unhappy? Can you check?
> 
> It is "netfilter: ipv6: fix out-of-bounds write in fragment
> reassembly", which was in the same branch and left it in the same run.
> Its new check in ip6_frag_queue(),
> payload_len + sizeof(struct ipv6hdr) > skb->len, runs after
> ip6_protocol_deliver_rcu() has pulled the skb to the transport header,
> so it is true for every fragment and IPv6 reassembly fails. The case that
> fails in the six ip6gre_{flat,hier}* tests is "ping GRE IPv6, packet
> size 1800 after MTU change", whose ping is fragmented.
> 
> > Or is it the ipmr series? Dropping from the PW for now..
> 
> Neither. ipmr v7 stayed in net-next-2026-11-29--03-00, where every
> ip6gre test passes. In QEMU on net 28a371228d4e, ip6gre_flat.sh and
> ip6gre_hier.sh three times each, the case passes 6/6 with this series
> and ipmr v7 (Ip6ReasmFails 0), and fails 6/6 with the netfilter patch
> alone (Ip6ReasmOKs 0, Ip6ReasmFails 589).
> 
> Could the series go back to patchwork?

Ah, sorry, you'll have to repost as a v2.
