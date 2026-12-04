Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=mJaMqQjl1gcIfAA3ZkZbcyvmzKwdN8UVPSG0P8t23rdMemowtf7Wx/2DYqrcSvblZvJr
	 XAi+nP2P8XSD6a8b6djwVg/n7Bii6E55IiAhRXaG428J8Ir/5+fJRANZ/TodMgirfbrm+
	 CU3sH68RF/a9jgphQO5+YH7WWKt4s5a19yKRdNwo+A6mNryq0Ys3aWKbqwsoaJYkfancU
	 v8u8akckHGbZXYNZJGLqIpYTTUzZqISpr6CbDUpHZOAv4ZIvw/S3CJkfP1Ts7BGCOHbhw
	 ySWo39QBXBP9COa95alx/MHEMWBlj/07HfvTSBCjHRomVWNrsA7sLaQ4rPJSSi50FSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=v93nUP4jzFhPHpfeA51h3yo4vQRtvwD5BsIzCewkxico615VX48Qk3kNL3HA8TerfYGl
	 wRw5WbajNZpFNxxCLNsliPs9WN7NPZGcw+d53EU5Rkd2N3pGLfM5C1qu+KL6isXtD5frz
	 u+7VN+jkP7ihw/sQ+/HLA8Zx64JbK+Gt99l+QyhF9Ng9kjYAh11hk5vyo+SQ242Vtv3cx
	 jlNmCTw/W5xYUAnePMBBFr/RMoEKIodg4FylevGNqbsp6R4xCBak91IAmeW5WtPmrj8hV
	 azrcUcSPGC1oilzrCrjxUwsZKiQBoRk1RUK5afIAZCTn5myOh5EJi+Ihrq3d+jjg3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="L/oV7YTE";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297BB606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L/oV7YTE
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1482806a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=L/oV7YTE9NrFmS0cNFak18rrcaAPGOonWu+beuM8YdRytt/IgipuPAeOpIMME1paVx
         6oqPrDTSGX+6JuXMg9MOSwHWpnUSugWy97xlcfsueWT53JT1uDLkebV0Z89YyAjA8oGL
         QK0F2armRddmie8PXvfMSI0EJgc/ATqEd/1tRGVFERMHy/3STW9Bes1S1bMBjNytGC7z
         /LWRs5u3AjdwM/7nXSi0fTxswoThoVqhO10gz+2A/jeZ9EPDle3DolYos05Gu8mi5nh+
         Qutcph892ai7yWe1p6gqBn8KNe5N0NSaK/9gFzcSpU+ugS0RoBwlDxau5+MyAB+3XBLG
         zkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=GqmXLLM4tm4mlpOGAcA7icekhqsNX+qielmp8d6qYjNWvQEu6KnY1tg26KOkk3QBWo
         hjrc8+wP+HEcixzJfwe8GdB2UYsQtnIPzoDB9J6rGgJ0Ky/Mz81eKYfUA8z4FXYqJW0t
         Y3fSYbU/SVhSWhleg2rN73rovnJoycjzCJNRYuxi2qFCtoWNICi9aNDmvW11C8QYI+1U
         jvaL/qckeRTftIoeDdYk7wH+Qi1lf6eNYA/Iz/Qw+dgMI2wA7nlotIDnRqe4yNp3FpaW
         aGLdJg3zEwcIc1g1NURLt5IJzGjvVGfH5ZQBOJoP00L+UPTW+X0ZlvumKf6+gpOHCReu
         mDbQ==
X-Gm-Message-State: AB4q+uG9mOYZXa59JwuZflE4nbduyhphiqbjprq0FZcPcZzxdpM6f12s
	JIvpCn/xTjLfSm2Zy9sAOBgRi5MCXb428Iqzp/qHJsMq2KU8Ef9PrQmyyhlrn6L05Q==
X-Gm-Gg: AZFdTZc3lt60F8cR/Sh/AQoiAfvek7YiIH4JLbG7frJcQDCSqa1z02ldBjHeXC3ek8p
	pJCffI0aewki0E8R2N5FpfHF5eZVmrs6WPO4vxZPXF4FNoUU+VCT1EkybDNLOtrI2XtCqDBQkx4
	TzXR+7eVFK/CfOCQKaxYi8MrrbdWa02GfVrc58B4UgafnMMk2X8i+o0yMsWGorl6xhOTHd/uE3u
	ClCSuesb1dWqOzA+ZXIjEtIYXFAmuzbY50q0/09KudS/KnsD01qxyLzMQbwJlRBfcu6XJXd7Pa6
	M0RfQVU+bBzHbIYX1RZtBAwA/ogoxuGYwucuJ0ogaz3kdLBpUNSdcha/YumDIlGwiWlquC6hj7E
	jKFb+Yt+bhJEWM/hSXGcWXF05CZrNtacipkEq2woET/opvq1KTeHpOgv9CZogji1TvmXiVy354q
	uvY8kf53SFu9PWTNY5b1vttoJD8xSlldp96xdzaPMD0W/ApGsxxjofD0Oiy6cCmdzp4mMLc2d6K
	TXjFY3gtUQFSvMVsI5PXoyhHs3pXLQ+5djxvedtcn+/VFSVcaN2xDnsouBJyydlWrZ6q+VXAou1
	Ef5rEd8fvMJ+fIWsPOI8/3wSB0N70+JAaMLOKrPNGfAM8R7hCtks+Db10GA3dWwj8L86iS6OWDa
	deWiGwJoD4uZ7n0mSg8+SRl0TBNTNAGE+for3U7qxZQ4+NF9BMBqgvfdQHCNz//hUn46KWcO/KS
	BhEpUfPJuffz/bV4NFWYfaaaqclIUb38VjC65ix+oWdbFywqafxd7WLMt7XU9QJfbIsMUvsf9a0
	BVNiLeU4RuP/Mtkzeqz4+dKG/4cJBnyj8JkSDEBGD/dNDFB3Vm7pqGykJ6w87gdbbWG8tW/dLe/
	PH4SWh1JueznBH7R7FIoXJwcamus5h42WHAROo4RHjc=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
