Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603938;
	b=qjN1+E43qIHdyJoKzyXrxUBNi12dj+Qp7k+QQQyH/wqmL4FK3zPoMsbUvDMIhSFXRQ5v
	 h+62/m7dkjAbI/H62h1gdnECLt07bcHylFy34cr1zp15wWaJ7FCQf17D/DsnRXxQ1bzYc
	 ofnEx7fWk+GtJ3sBXW+wJBa36GdcskGoDqV+57HETwlk29LKNsfsYtMo7VLJs6oTdr7Jx
	 DpEu0oGIhIdmuDZMIlKhx5GFS/xPizNWFOTER+x1gbHIxsfe7SxGCR99DtJV4pVbV+Qjx
	 n5GxCF5724vrivG2P8INci9Xr24cY+uZf42bUtyfdGh+gCr229e8X+/gpFjzELmci3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603938;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=VZ+8IUXf24c+XWPAVlCvcey9sv2Wfvcbg4UOoJ+S55w=;
	b=W+qJBnia2RhsvxzzSojENgL8diSadGntldcrZtRmdbACPJ3SLppmySfddt2wZgcgm8pb
	 bR0+Orfu2+PQYlP3rVpERnYNzjQ78IFPXPzbIgz+y+yH3q+rD6JsQo+aLuO6uwjW6qAET
	 NHD05GO9TpWzaGNeKAxFvU8mceWuPvhm5456jcnC9jNgo1fXnhgqCyEsRaVB+bclRAtF3
	 RTUYRaxF1OdDc4ZgDAPBBSdi47imSIYmN/hkMxz5cLTS3l2OrESp8/WPkugoR4JG7aLBx
	 Dl3PNXCQ1n8vmDB+6vcyxinKMbBex5GgF7UvKy3Jr7Fk7eBUdsf1KWSJvWuR0l7BXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=hcLiRceg;
	arc=none smtp.remote-ip=136.175.108.89
Received: from mail-108-mta89.mxroute.com (mail-108-mta89.mxroute.com [136.175.108.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA20E606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA20E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=hcLiRceg
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta89.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c525f616000b42b.00b
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 04:12:09 +0000
X-Zone-Loop: b8d48e2c6790eb0c658a8c68bed1b438150dc04985d1
Received: by filter007.mxroute.com (Postfix) id 4jzc940w0pzWZYy;
	Wed, 30 Dec 2026 04:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=VZ+8IUXf24c+XWPAVlCvcey9sv2Wfvcbg4UOoJ+S55w=; b=hcLiRc
	eg8TzgJJCMDbqIAPNAKh3ZDZK5+fRfQoBxd5RT+V7mkqgZPpVdDh+ONOyNSroXktyIbbrgUVDIGWD
	/It/3rY9umz9sG4E73P3XzTnMDUOUj2eJRCpo8ujb7/HYzfUrH7kjrmN4lcx9f3RbJ2v8nOTd0mTw
	wDfwq4Lg9wmPk0uAKFs91IGqREpmXdogFlM0/2vLhMevgItvknDHFN+HrwPUjkijHORboOEwx0vV3
	7hJ/ihDACDfMEy9qCOrZrJzVga311xsDoJRN4FtqiFkT5d5vfH7W3d7Tjl8BTKZH1OrQZdlrP2kgu
	FdcxBo9w6zOAycSCVlAI7m+yEfAQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xil2k-000000063Fq-3juz;
	Wed, 30 Dec 2026 05:12:06 +0100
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
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association shuts down
Date: Wed, 30 Dec 2026 05:11:56 +0100
Message-ID: <20261230041157.324267-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228221204.3204097-4-valentin@devling.xyz>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-4-valentin@devling.xyz>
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

On Mon, 28 Dec 2026 23:12:04 +0100, I wrote:
> Free what is left in the queues, as the deletion does, and end the
> partial delivery.

Hi all,

Austin saw a complete DATA message disappear on another stream.
Sashiko [1] caught the same thing with ordered I-DATA, this time
on the very same stream! I was flushing ulpq->lobby too early.

In v2 I call abort_pd() first, when an association that reached
ESTABLISHED enters CLOSED. That way we walk the I-DATA streams
once on shutdown or failure and skip temporary associations.

For DATA I move messages from sp->pd_lobby to sk->sk_receive_queue
before draining ulpq->reasm to keep them in order. I wake the reader
even if only this association's messages moved.

In my one-to-many I-DATA KUnit test I now get
SCTP_PARTIAL_DELIVERY_ABORTED, the complete message, then
SCTP_SHUTDOWN_COMP on both shutdown paths, with and without KASAN.

[1] https://sashiko.dev/#/patchset/20261228221204.3204097-1-valentin@devling.xyz?part=3

Valentin
