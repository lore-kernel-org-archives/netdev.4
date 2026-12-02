Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234442;
	b=cBagsefH5XsWgPs6aZp7ufogwcuyabTRFDz/ksyfOgTnzBgELka0iHwPIIbf8/+zUDTK
	 QsnvNa2Q9uyDPyA25RKRSaEgj1mpfNWIgFNVE8Au8huWiu0YoAKCLQPj/HEF5e8kWibQL
	 6z1Ja+cWVkd4S2w12aq1nODMlDeXVHZXcrVxK5bn5dA4v8Ay+b6G30+mT4Avi7KQqm3Nm
	 8KJ/cFmAsFumY/rAeQZBt6g0y4jpp6D7n+Mo23Sx5Gslfb6PRtuwoRZW5XHirYusROtas
	 oCGqgPZ7cTnr8Q90mJsOxAitqg5Dwz7WUAwumypd+loq7RSrhadmXRDDWYAkGsTfEsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234442;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Organization:From:In-Reply-To:
	 References:To:Cc:Subject:MIME-Version:Content-Type:Content-ID:Date:
	 Message-ID:X-Scanned-By;
	bh=S9+yFzHUCbnGZaxFl9Z07/QBFOUHkW4FZGgpE/OTj5w=;
	b=h9w0UiSpZ8WIBhOc/5yY7SAw79+jNPd3uWuFkrvPRqlU4K6sESI2HjAj20NLM+bWrbjx
	 3Mr4V7pTwZsveF8nxZIzZKruRCFFln3cgVA5hQCN5jmx17amtNMO3lC+hTSKUd2oTCVy6
	 18GgpGB0/B8GZBy3h5RcaVqyKELYZ9fcHDqKx20aIoNNSrNa0Cc8rRH0YURA1+BNyGrSh
	 tFbCidEc2epIda8KNKxWz4nsodtS5Fr7dcwbD/XIbYiPdAT8gEmmmyM/YUACXWD5cU269
	 RTklJ5swoqVgC0gsdt+j8ClZ/42VINxY44l2OTQpLLdHw2YtY13b22wTWdq5HDRhdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=deYGqYdh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30A1606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=deYGqYdh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796234440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S9+yFzHUCbnGZaxFl9Z07/QBFOUHkW4FZGgpE/OTj5w=;
	b=deYGqYdhbFG2uo+bDAvMCStjQLbEVwgOq1chZeBKEfbfdrho/zH4WrS6onIWPe875oIZL9
	LI1QYQRwT5RdmsHIHt+t9EqiauSJIYlZXU7MtFfMJ/xYEfwaqJz77G6bHNqYevANZ5Cbkx
	HjVEWo0kKyYp4p45bqr/OMFGOpwrStc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-502-SyFsOBrJM0e-cuoSwdqG1g-1; Wed,
 2 Dec 2026 18:00:32 +0000
X-MC-Unique: SyFsOBrJM0e-cuoSwdqG1g-1
X-Mimecast-MFC-AGG-ID: SyFsOBrJM0e-cuoSwdqG1g_1796234431
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7AC81190569E;
	Wed,  2 Dec 2026 18:00:30 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 577C518089BB;
	Wed,  2 Dec 2026 18:00:27 +0000 (UTC)
Organization: Red Hat UK Ltd. Registered Address: Red Hat UK Ltd, Amberley
	Place, 107-111 Peascod Street, Windsor, Berkshire, SI4 1TE, United
	Kingdom.
	Registered in England and Wales under Company Registration No. 3798903
From: David Howells <dhowells@redhat.com>
In-Reply-To: <willemb.28692c2f5394a@google.com>
References: <willemb.28692c2f5394a@google.com> <20261124161302.4044422-1-dhowells@redhat.com>
To: willemb@google.com
Cc: dhowells@redhat.com, netdev@vger.kernel.org,
    Marc Dionne <marc.dionne@auristor.com>,
    Jakub Kicinski <kuba@kernel.org>,
    "David S.
 Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
    Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 00/10] rxrpc: RACK-TLP fixes
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-ID: <1051163.1796234426.1@dhowells-thinkpadp1gen8.rmtgb.csb>
Date: Wed, 02 Dec 2026 18:00:26 +0000
Message-ID: <1051164.1796234426@dhowells-thinkpadp1gen8.rmtgb.csb>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

willemb@google.com wrote:

> Please review the (medium and high) sashiko findings.
> 
> Also appears to have a conflict with pending patches.

I'm working on it.  I'm working with command line Claude to try and work
through the issues.  There will be another version.

David

