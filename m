Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810843;
	b=x0CI6m/syw7TfJbUUILP6pOF+feGR3JqFxR3zlp2HkNNSzCgulqYghdB6t8adhn/cGP9
	 u06KJU5Ik/chVNc7I4zMbkKLH8PcT19uNwSahCUAccJ9BtFPsbDVtdOp9PJSBYQvkcKkc
	 8RfBUw6Mnck5Mwak0FxAIbce9ifoaFabiA2PE+kJ7QdBwADYBF4zkLC4REABZZRLppMHo
	 uqbIimZjqp3dvItW+g7mwEb99oAB2CQL5D08ZzSR71CXZdXtEpOkyk9faacYPSSxJ3ilU
	 uU1hZsbv0uCx4DPhk6JI4VlEmUYgUJ7KEtNxbwDI3MqVtzE4/gUB0XNx/Ze+c69PsPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
	b=mZosgmK9fKG4VXBZsZgCPj8myCC2WXRNhOUKbv/Hq6/+sJKzpRO0P99Fg+rWdRuuiDBI
	 HknzxO/AwAZNPMpuMDe5SvFfGdrZsqHqbJFYTY0xmmQLCYvtx18YXMeotDrYpoWkD41iZ
	 nmH+SenlXNo1TDY5PGrm0JmlzapmAgCrvBAu89GsIi0frpDs3B7rSfeoSYV/8BnF5wBa1
	 h36bZKykqlpZ7ex/nn6bfFlNeO7iEQ1AqdZ0Ltxb1QjXuFT3vz2XkQZI9IQYcT1n6PIhW
	 /bjvmdJH4rYPF9e2nmMk/OUS+JRkS3XqaqPBVgKky7lwN2uMIipIzJOEKFbC7Vth2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDs9DETX;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3E5606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDs9DETX
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd69954c755so426532a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810842; x=1797415642; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
        b=TDs9DETXlrxzKE3EaU2z3iXICEFwyIegHbq9K5fJwOEKVp7OzevAwIiKPNsxXoFjUw
         R/LqX+T2Y1+ZmidTEbtwLHIy/Rc+zhV7TSZ8lAv6QtATmtVIdhX9DQRB2/LTTxZstb3K
         le62DJSQvH3qf+tjn42Aft7xxpAwoYyo8gskYp/SsUuJYkAwztTwepim3mceI6fEwSy5
         sNHHObdZSVTBIAhgKqdeb2e7R7HtHxypenPzAjMn6jc0z5fmOj0WbJCDyUTTl/z+mS9l
         SXFJthaXq/GE0pA0WeG49UqFBb+tgyoZ7EHEXlbui3yxDghDRbsflBL98va1ZY2NbEns
         EVWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810842; x=1797415642;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
        b=nsOYLRY96JQK2iVbutxzjXrJzI5upMSoEO/b+cRXK6jpcLnGWjHNkJMcjKEXPzypDq
         PySbXrXWjbvCmORAMgGUee7NS41sDMoXv88bhFgvKKqDOdpUgesKA48WpgJwFY4jyF38
         12FV8ETPkQ70AQ6mkbz04YrxfecyrmO72Hw6I6o083pJNF0ywmauukyoPB1Mqiy3EIND
         IAROoQmw8mLGyHck1zTa2HbtJh1ZUKaWUL1mIm7RopJHHL0ERtAqHuopkdL0nFJ1j7aR
         MeblUNcS5P6l/gIGwO0aqLwC+h5OMFN0W+yJ1naHk2A/+LiHe4BHTsm1N9P11bfZBLMl
         uscA==
X-Forwarded-Encrypted: i=1; AL+hErE2FgMUQgCXKOyMxyuh1VX8meT4yQFPO507y61rnpuYPpiJMmvZuSH8FGuqYQBx5+qbzn6TzIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/xeP36+CMqDD+2YfEuZBdh/wDWz4fmWGYNowMrm8SOeeUsjEm
	J8yngoxJpbaDdJ88+WzYPRWDcCheZINddFJVbevq9JnN6KetHQMdbIAP
X-Gm-Gg: AZFdTZdcddnp/hW7eSV73kbhYTA15egcNsVYjvyCFpOVE+gZlN3w4r7ha94qBEHCbxX
	huA6Zwo2faou2y8pPFLh4lw3O19nIK2Ww4NDSXGNGyGnKpIvw6YGrBYIn1i7TgEV/+2i32Qglxg
	YfeP6XDWECyBmukr7wlFR0/LopN6MAXmS16eH4HrXZsVX2jK/TV+ccdbLt6uo8SDmfYQmBNDMKk
	nWFhrBhOPX3QOcVgjceQQfCi4bBEyPFf23j65n07s6QXMQA1mycgamYRbxC+eyeYiST6CnlduYr
	7juG7/pLqqwchbKtHx+PM2Y4YUSqsqr9Y08xRH0uad7dVKoQHOOzpi+EbJxBnhf9a5BuI8RIv2u
	/SOt06zM5cNlFA+n+4E54gqN17EMtnkWIVtdFtsO2R4Pqge49PKTpCsjRwI9aQOew8PESYhrLVD
	PeggI7gv/T9GzdBZrP06OwxveZ3nASxu/3gu5SEteETx4eKgJOXKKtLzr8vr6fm5RmmaSEA42xu
	edNvuNrpy416WOWsYZt9EHBOB1YHSeVThtzw8bqlBY1sf32tdaB6iSndDwrEEcE7reoUuVmJLUz
	bJkdgGfZs6pzNEp5BzaiyLQVT3ItvXISLsgQ/s4nsFikFpxMdmRqlpU=
X-Received: by 2002:a17:90b:3dd0:b0:3b5:2cc8:23a0 with SMTP id 98e67ed59e1d1-3b86f3be8f9mr2954762a91.41.1796810841788;
        Wed, 09 Dec 2026 02:07:21 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fec1ab9dsm1326227b3a.27.2026.12.09.02.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:07:21 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject:
 Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination binding
Date: Wed, 09 Dec 2026 10:07:04 +0000
Message-ID: <334818c18490409784e5c4e378260c4e@kernelpatch.local>
In-Reply-To: <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
 <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
 <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
 <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello Julian,

You are right. A HASHED non-SYNC connection can already have a forwarding met=
hod such as BYPASS, and merely ORing the destination flags does not replace i=
t.

v2 now enters the destination-inheritance path for both SYNC and HASHED conne=
ctions. It inherits the forwarding method and NOOUTPUT from dest, preserves O=
NE_PACKET and INACTIVE in cp->flags, and updates the hash through ip_vs_conn_=
change_fwd_mask().

I will post the updated patch as a new v2 thread.

Thanks,
zhuorao
