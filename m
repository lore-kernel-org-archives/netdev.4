Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603914;
	b=2m5KY4/DjsIG4PtjW8jg/8ws4TEPLdLE//aIDLERThaUDXfCKbo6wloVgIpu81fJtxXc
	 tEZ+NBhSp6ph+NhDmswrHnXfRUp3iZhrU9dNFaKiafN3e6j1aFiju75XxLjIGwgwHun8z
	 nnGBuHJNsG6dlST2c50D2tzqG/oN73Q3oS53qgh0nhpyCX/d8upCxNEPyKZLmZSz25aV4
	 mWNOnGyDwWxiyeq/tucz/n9e5xkPZ72mmsPFj82qNEYGGmRtFbKCQCSx2PYvOhzptUZU/
	 JjwDbleyPVOrNXl0ar4vxSVVBF2XClJiRA5RXdUIwtmj/gNBYg7HKq978a7iioTzVtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603914;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=IkQ8FMEtM3bVnJq/4IXkX0dvDT/N/ewaeqJQmeeegOQ=;
	b=dSzLGVupLcIdiwD3JUAvYRLknfC3zb361Ol2V3RYbM9PyN6cIaFUWcDiGKRETVUIiCtX
	 0EfOYFlFrqBM+qSoojkP3No15ctE86q0U/zNwsZJkOgReJPX5E+3jkC4RV6V31rGUurEh
	 JwPlCPERQeWYYsqn98/Bgy3M32NeJf2XjNgR5sTa/mHMTJ3PyR0iL1J0wpNPVbcK2Fomg
	 LRZcTJpyck6o4q1OdBugvJR3ux3TYHWFDPbYvpuAgCO+m3eYtVJNLC3rT7rBTnjXw94vQ
	 Bj8rZn6+N6oHFpGjH9lV/4L2D4ho9Ymq2HpKQgDw++DyepUX7cX76rXc6sB646olQlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=BRBkx2pe;
	arc=none smtp.remote-ip=136.175.108.72
Received: from mail-108-mta72.mxroute.com (mail-108-mta72.mxroute.com [136.175.108.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35F6606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35F6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=BRBkx2pe
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta72.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c5258dbc000b42b.00b
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 04:11:42 +0000
X-Zone-Loop: 45660f5f5ae9386c117b1a743b84d63f190da25e3a60
Received: by filter007.mxroute.com (Postfix) id 4jzc8Y3k1vzWZYy;
	Wed, 30 Dec 2026 04:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=IkQ8FMEtM3bVnJq/4IXkX0dvDT/N/ewaeqJQmeeegOQ=; b=BRBkx2
	peg6daw5QjIXydo/GMkuJbPCieXFlCsXO+buzEc8BGeFu7TmTHAdi3O/jJK8qKENHF+gYFIe5vvJq
	WsfEkP/mK0QBjIP71zpVxVx0OogNQU+5FZrzYt1kM/RNkgHvfv8xHqK+bN72W0jDLEoZLMLRWhYgi
	qULUwdHyfBbSr22byNszKt1lV6VJi5WXNLU/8AwV2uPRFrV+RjQtG9p++oKFp+2nmFTr1H06lveVD
	1JZuRqqVhnJQE4HC9z0X9JADSnPmttbw639blUPelm8V3NrPB6rvGiXL5fGIuV6S8N+ANS9tOfDbp
	nyTqCCXAUn/V0JDM3wMLfRSUnEMw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xil2K-000000062qN-1hKf;
	Wed, 30 Dec 2026 05:11:40 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>
Subject: Re: [PATCH net 1/3] sctp: copy a fragment for reassembly before acknowledging it
Date: Wed, 30 Dec 2026 05:11:30 +0100
Message-ID: <20261230041131.324121-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228221204.3204097-2-valentin@devling.xyz>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-2-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

On Mon, 28 Dec 2026 23:12:02 +0100, I wrote:
> Only the fragment that the others are linked to needs it: a first one,
> or in partial delivery a middle one.

Hi all,

Sashiko [1] is right, we do copy middle fragments that never head
a list. But net already copies a cloned middle fragment when we
deliver it on its own. If we wait until reassembly, the copy can
fail after we've acked the fragment.

We check the whole association for DATA and both partial delivery
flags on the stream for I-DATA. Checking the U bit and MID too
could save us some copies.

> A first fragment now holds its copy while it waits: a peer
> can make a socket hold up to twice the memory of before.

As Austin pointed out, net already copies a cloned head at
reassembly. Now each bundled first fragment can hold a packet-sized
copy while it waits. We still charge per chunk, and copying before
skb_trim() can be quadratic.

I measured the drop in system-wide MemFree with about 208 KiB
charged to the socket in each test.

                            net                 with patch 1
  Two-fragment messages     ~29 MiB             ~29 MiB
  First fragments only      no comparable drop  ~58 MiB

I got the factor of two from two different tests, so I've dropped
"up to twice" in v2.

I tried scheduling and charging skb->truesize in KUnit. After 55,800
bytes rwnd was zero and the next sctp_ulpq_tail_data() returned
-ENOMEM. Copying just the chunk and the headers we need would also
save some memory.

[1] https://sashiko.dev/#/patchset/20261228221204.3204097-1-valentin@devling.xyz?part=1

Valentin
