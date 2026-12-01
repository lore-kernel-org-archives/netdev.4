Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170893;
	b=q+fwRkjT9juxbm8zWovTipunuyQHzs3/I5toNPurS+Qi75roqXz03siFNmPVYD/vlxXU
	 BIYxbeC9ws3/3LxNSrq/bi0fyGVB9cqQDkcRZ4giPZcIzbA7XT70jgv8TDgetf7CVo78D
	 jrlSI5/nZyU/d9nQioZWv1Oh1bckDpdCjRMQntcrmhr3/aijGEMZbkEuqvdd9dxa/f72k
	 HE9afT5BvGqLXo66hGbRuCh6RozHWr2k4oIUUjQ24kK7doSGukxPvrja9RCJC0+iERpRK
	 fMtUUpl5+14MdmPZET0wvlh9Zs+Tn/VnmU3GeB0vJ5bUBNuuJIuYtqJrt0gzJR3O5ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170893;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ksOStUUdbV/G5ZSNR6dKtOS4eZkegIiKfNTx2RA6Zmw=;
	b=PIhjIub/GAsR7kCzN80qxh0qmP6mddI7K0Ky5Yo2el89deN+s9LMVWTBlST5v+j4iXTp
	 IDOoDOxihDPUzQED0afga/6xSwfGdxg/8DzMDmSCRGs4oY/SQhzW0lFVMzorvdkT3xuES
	 YIunbM8pLpwkoNIuY4GwZ5tlTC2IrZLC0N3kmu6v/5yaRjUC0iu5HbLgK5Gmq/SHY4/g3
	 FP8xo9RukEEGha8PvuXCEZ+mkPzlHiy/6+B+bFqpr1I+SnDexyjiAnb0NHyaigf0y4XpG
	 R/2CFYw77+KmACKqT5VuJGvQ4dH2z9TfaYx+gD/psxKo8RD07NnooA0mvork0IMKUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=kVvEADd2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=aQhfXLrw;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E48D606A320
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 00:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E48D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=kVvEADd2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=aQhfXLrw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id C0665EC1178
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:34:19 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 14:34:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796153659;
	 x=1797017659; bh=ksOStUUdbV/G5ZSNR6dKtOS4eZkegIiKfNTx2RA6Zmw=; b=
	kVvEADd2RdQn9jSMZuS3w3/sHc9mic7NgQuHBY/HdVKovcgCn3L3wVL5mjbKLZ3L
	a3oRYlZYDkalvUltyFVoSaSm9zU7v6eTpkoBN3Y1aRXsBVCxpLRcEZGdCaoeKJjv
	dtMcB7ijh82HYZkDCIIUONGHs73l+0uX9aLijdOOxyjVpBxZLyoa0VFw0U9IaepN
	/XDhJRNwVFUcU0Ap+jvlaM1XUdLNVuqzPZs1F4cWA316gLAeW5dNAERfcqqI2U0h
	m25xBO4Fhk/5a4cAxHwIUtw9q9dvI9FL/UOlP/inT7UyGDQh96zhsAn0LU4UxcXQ
	81crCJZsxmt/jo+594sUZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796153659; x=
	1797017659; bh=ksOStUUdbV/G5ZSNR6dKtOS4eZkegIiKfNTx2RA6Zmw=; b=a
	QhfXLrwY4Wn/CqE6tNL0zHqud5Z4tZu6vhCNGe7stlKvFtU94tt9ANa8dZJ8dTHE
	epG65nbmH+/1RvSbzZ+FYCB16mXilag1147Zug1h1mAZ4a7l8KIqg41VfDdMC17/
	gAxckZMXFDdDsPk5C3JRl/EoWN+ih683tySYx5aTmKlHthbGgT6nStHWxv6LWj5R
	qltImnM4E9VReKWVOxHmiAzriMCFFQTQwnkHzeNQaUC5bwdQ9IhjqqrL4FZvHJfw
	YLZM/YGVnL7UlxC3bR0os05s22Fv6pa0hRhoy+RoHtVkLm0eAc9Rw45ux7xpi4p/
	uPYn5GhADrlQ+BCz/Sz6g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796153659; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Or3EuZiuBkvGUhV3Dn7fNTHDtDKOh4ceKj2Jq//udfM6VPE
	iuk/fDpK5fxVVW6ofb29F/h5Wv1Wbb00/mGAy4bZvbzOl4Duj1AQ7/jt07z2w/ZB
	Tfuxawd9LsUSynPIVPtewC6Yx+sj31+TLhsl3ngfqg1HgsMyDkBFim45aNM65MED
	B+Ur545dwXb3W+M77IM9Vu+E3dEo1kBB5655sQWMB8vslW+IFk7OZIALMOOzZ066
	aa/eKaTrMoSNGi0FjWd/Ye7gaXuIeHzskjdEAhPCzuk8DQif5d9GBrCexV6tLr0n
	H317KcEMV3mOAvzbfN5YHeaBPjMWfi4vgvG+fJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rp5MaBiDQk+PaWlTWSvXlQQdtQAwO3Pi9Hi1ciIpW3o=:FjqZd4HEFBv7xqmUkFLYH4K/OpRWRNWJP9Ugidr/Y+0=;
X-ME-Sender: <xms:OyEPa9NCj9JHcfqSoCk-ohoiLPui1LXTQs6MDrLMEyMAbRsWfKm3nA>
    <xme:OyEPa6zZG83-UIhW2UuG0yUHv4QRvuLlMn6E-uq7ygD9FHkI54p5jZ6Kjt1OvSi_H
    2HQ_5DqMcZAzaEisR76-dheo-A4aYRbiZQxoBpV9LnTXvkGWlLnPoc>
X-ME-Proxy-Cause: dmFkZTEOeyzPRO5FsUzr6n8yeY9oKz2Se6b7TLoojc6u+WBmi3ZGTB8W3RN1LitJO7+1cs
    vlwFuACckQGsBY9DLlrMxZvfpmJ6eANOhwd68/pG9Ik+B+sTGbZVjX+IUDHaLdcW0YbXLv
    uf8eVM7wSrr0PoQ/QovDmBcXQBp7NFLWDIroOo6ycjRZKLbwvPl/zTux1/4TpUrTH9K+V3
    /QaIbu7Yu/siFiWs+IvzEOkjUIbBQmgxVhVhrpolJZHv1Mh2PzFa37Bcqda2LGewYFwK9n
    Liybrh3BPbW+f8V4kNKZ63yaF+ruZtz9UV5IhVPGTAStNqoPJXkXYMyrUmHDYLB7UmIZkb
    K3V5Srtp8xLjjkLgJ0gShE2AcipfS6kfjh8MrSQFAT8B3roNpdEmfEIabcvR0ICWIY7Pda
    k5clMZJQK7cmULdh3S+A/akUGmqvIOe9RJTSvvijphEOhG4/ovsEsvvTKAFEJ9WnsMCrGu
    6BQPkwqt/jxQpj0Boc3DBt8JWScL+0t29Wa0ZiBOyKPq8sCe7J3iaUc8fjLWnoH1YCHwpn
    mfNB232pmLtbAE+bOENJmqqQphhfDrabe1Zt0a56u/j/w5ZxhIY6CtiJv6IMccO7StahTC
    q0BLnnb+OBvUCTBlreK1cTHoQthQWUIOsgBlxDFDSpqBJ7XCJOkDz0aO1bAA
X-ME-Proxy: <xmx:OyEPa45lX_FOWnAZW17UeerAfslIKzFF82MrQdMXBOQr7OCf3Lra7Q>
    <xmx:OyEPa4JXPKByk9a521ISdwxN3j_4tuz_Db2HnXof51Rt8J-y8Up92w>
    <xmx:OyEPawxSds9zg--2dLw50tEWMnytm6Y3Tk8NcqgFCDPO6aUUCcnv3Q>
    <xmx:OyEPawKKDKXzIO5VjgRhjBsjBsuOR0Fc5Vc0dXhqEIVcTj4PZvl32Q>
    <xmx:OyEPa65SuEsONY9mcgvF5oVjlf-wmPmcwf7EuNiDfBQWEd_OFpJ69r5_>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 412AAB6006E; Tue,  1 Dec 2026 14:34:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AT1pJNiQiwg-
Date: Tue, 01 Dec 2026 14:33:58 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Paolo Abeni" <pabeni@redhat.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>,
 "Fernando Fernandez Mancera" <fmancera@suse.de>,
 "Mina Almasry" <almasrymina@google.com>,
 "David Laight" <david.laight.linux@gmail.com>, netdev@vger.kernel.org
Message-Id: <179615213775.2.1422504045964811119@bacik.io>
In-Reply-To: <e57353ef-9994-4ec4-b831-05a4fa41537c@redhat.com>
References: 
 <20261113-b4-skb-segment-clone-fixes-v1-0-f777fb06f3e7@toxicpanda.com>
 <20261113-b4-skb-segment-clone-fixes-v1-2-f777fb06f3e7@toxicpanda.com>
 <e57353ef-9994-4ec4-b831-05a4fa41537c@redhat.com>
Subject: Re: [PATCH net-next 2/4] net: skbuff: don't clone a stale frag_list member
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> I must admit the problematic layout is not clear to me, nor if there is
> anything build such skbs in the kernel.
>
> Could you please clarify? Note that in the latter case I think we should
> drop even this patch.

Say gso_size is 1000, the head has 500 bytes, and one member has 1000
linear bytes and a 700 byte frag.  Without SG the first segment is the
head plus the member's first 500 bytes, copied by offset.  The copy
doesn't move list_skb along, so for the second segment the member's
linear part still matches the segment length and it gets cloned from its
first byte.  Those first 500 bytes go out twice.

Nothing I know of builds that though.  GRO's heads are always a whole
number of segments, and with one of those the clone starts at the right
byte.  So I agree, I'll drop this one too, and its cases in patch 4.

Thanks,
Josef
