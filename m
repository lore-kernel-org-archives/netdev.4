Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874349;
	b=Sz5djm9GiMTDJCGtNX+mD11xwFpcyEsbtde52Lxuijl86xbDZlEkPYnKDphX7LI9Idd5
	 4A5yCu/cOI3fxSSrQ8aIDREez+xhtKM4B3vQHdz3KRWqbIIVIpG0JxwUBX4By/GSemPAQ
	 Yt6Q2AEwE6CscY3aimL/vVdibroIcF1Te6JNTBh0lKc6wCmDGnqP4hgHDMU+4nJagA5Md
	 +4Lk7wifAW+VCO19ZIXnAAaf9IUC4Nf9C9xlK7wmYmvI5l9IoLVvZ7xyW+37x855PPdJZ
	 9AZ8jET2zK1pPHuowTv1O8SGyLDvqEPOJ8PUvNmH7t69bWCnUJ50CCQUR5fksHSc3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
	b=XZ5G/B4SopPM3nzRInL+6d4Yykc8L2wTz0NaMLylMXf9uAh5gp+29zTjbJSWq7GmMhAi
	 U/8MH4wRmkmBa96o6tx1iACNnrA7u+lKY/YGL5RsBYCbB5PmCrGSxCAUf7rAKMwDFEzK2
	 a8t5VdMEF7nCEmSxbn69nsvHf+mDqij2VpIwxlgsZmvKg/nSEqZJRhM0fJ7W5wrOGPuNi
	 4UHU3gYpgmb2x7X7hvQhoEka954SnOzED/Mk5JEkEHWvvTmTFakKIGGfoEi23yC3qEe+Q
	 K4XGVtE4Rf8acLLL/rNDGkb2ziFfhTmrPiWk34ShH3k8ZySck1dN8GWqg9TP1ENtBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kanfFa4P;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EB9609CB38
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EB9609CB38
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kanfFa4P
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f721f49a7eso107775ad.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797874349; x=1798479149; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
        b=kanfFa4PmMojJDpwjhig5RLOFpjiU+8Ki4Gc8ZmDG4qnicaqS7A/JUDfQYhrspVUEU
         i4NEVT3LrjSSS++Gn1gHt/v5TlX+78U46rKK1rWrMA4q9tN/RUPQT1J+DIR0kiHlLzHE
         MCZ/J0YMeGkes4zeIw0LXo9PcsPEdCJy+aqvmlGmyQgPURoBfwmir4yAyVkUXxVvsnV8
         zfZEWdsPbEw1Eo1uNylOZ64wkI32EM/SvkK7CK4m6a+yFvqXyrv/AdljvOOc6IeeyZ4k
         SznjBmxf4clq2iF4qOFr3rAZdwPIg7Qy0HLrY7h+9QwTs/dVLbxbkEztw3YctvchW5vO
         dE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874349; x=1798479149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
        b=weyDT9fOInsC1FHRBme6B4Fq1hPSsNhNaC75beQfrl7kZKlVj8c00Ty2d0VySVM24p
         pgOulGjXIB99uC7FPxE7ROZLlOIU5VLrzVeUhUsHkOg+jKG+KvZZZfea1L5PXZUOG8A8
         9oQpCs8PA3rjcvvX0UK1TfWsIepxKzzRTJJSELGG/3sOD6b+maidt8rKxTPcrOeWcmDh
         pt5pQiNTZlpL4USm2Yn0i+htwRcLxKWIdKnlt5bOQp5ut1usD6c1GUe8XSDAB/umKvRp
         4heH9Qohvpw9jdk0u899gUXKJKoWcTpso4lgj67hprdM4fTsHSMrGbLAXqJDFN9f5nMN
         ZT3A==
X-Forwarded-Encrypted: i=1; AL+hErHUdGZdza2Iz3XwEINvHr7LuEnph4yw/3P2YWg8OmY25hM69bs3BjBZs1vrgyz8MTlZBL5f7uE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnijrV4wTvkwc3wsyCijSMbosI1yHL6LOkN+j9FD9o7JgfnHMD
	bxJSnyNOPVhzUclUq4L6Q9jYIz/EpvMsoyN0g+sqS693qoiC3/5pmhTDpFo0yBwWkVQ=
X-Gm-Gg: AZFdTZfrYJ6KJqm7fodTBWvj0PoBDs1MbSwvJ1qeO71qJ/vJPdeOU+ke1WNAOwsrIrh
	7U53qlV1ZebmaPwYUhN/bYmIps5PAUIUwueQpUxfP673HdPRzwoqduiI7MkMS+YD75QohWRCPHa
	OQs/kYy3GW4zEp/xpdu03UUqmKK19QJdr5y36pzgC+dvqgBUDRU6oj/Q+bE2TvJuIQpIKCQcgyz
	lpaFP7Q9R8V4zSZXxWgU8VyMOdJmzPOfzve7iOY3QvP8/XsyU/9xxnWCdPdDhweXNWVwnXSPDoZ
	Xdqv2NC2H+z1gH6Pt9U7AJQe7XaXlvtivhfEGgHuGEythkjszDPDgdPfQnJax9scSd3AwGN0Kb5
	PSVOoCzKwDwpxSXZ+0Ptn8UwlEuc5vChO5bjGyBNQyxhAtLSOPKdvExfFJvO9zNN0x+FheVx8mY
	IpztthC6Q9Ruzu/z1KlfJ+oQKQN2lL+lIxI1HbvGZrB9i3daHbh68Dqks0gG0fVUvLiTl27YAMB
	9nbTm2YJQ5y4QBF2nouf3F5D5PHRMjcPaIVss8Hr0/QdTSxmc2GrpYXO2Ehp4NMPA4OKbLIfBbW
	jtsUy6IVb52topOuBHWYQ6v43auLik5wgIYDJLb1ioI8mk+X/LOPyOYr0gr9X1Yc
X-Received: by 2002:a17:903:4586:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f58cb3c4cemr60867395ad.3.1797874348688;
        Mon, 21 Dec 2026 09:32:28 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:42::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm36474995ad.58.2026.12.21.09.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:32:26 -0800 (PST)
Date: Mon, 21 Dec 2026 09:32:24 -0800
From: Joe Damato <joe@dama.to>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net] net/mlx5e: XSK, Set the pool RXQ info when the RQ is
 activated
Message-ID: <ayliqIKQuP5yww4+@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>
References: <20261221100252.3190641-1-tariqt@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221100252.3190641-1-tariqt@nvidia.com>

On Mon, Dec 21, 2026 at 12:02:52PM +0200, Tariq Toukan wrote:
> The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
> is created. On a channels switch, the new channels are created while
> the old ones still run, so the pool is pointed to the new RQ while the
> old RQ still receives on it. If the switch then fails, the new
> channels are closed and freed, and the old RQ goes on receiving into
> buffers whose rxq points to freed memory.
> 
> Point the pool to the RQ when the RQ is activated instead. A new RQ is
> activated only after the old one stopped receiving, and is never
> activated if the switch fails.
> 
> Found by an AI-assisted code review (Claude) of commit ff1ee9cc8993
> ("net/mlx5e: Fix XSK pool corruption when switching channels").
> 
> The use-after-free was reproduced on ConnectX-7 by making a channels
> switch fail in a test build, with an AF_XDP socket receiving traffic,
> and this patch was verified to fix it.
> 
> Fixes: 39d6443c8daf ("mlx5, xsk: Migrate to new MEM_TYPE_XSK_BUFF_POOL")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Reviewed-by: Nimrod Oren <noren@nvidia.com>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c | 2 ++
>  drivers/net/ethernet/mellanox/mlx5/core/en_main.c      | 1 -
>  2 files changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Joe Damato <joe@dama.to>
