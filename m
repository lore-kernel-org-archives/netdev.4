Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415550;
	b=ASET0w9NbRhRZ8QDvZcqtVhpByHw2EQZuk8o0MSNgv1pbz22E8ONG1yBtrxNb7/5KrcK
	 whc3HzrcoQuwYe8rXNMIznD67wKF0kPF6P9algCuoaVTmQT0bOncDJyGj/s+RDtc++TE4
	 Dw6HZz+UR3X4r2kbAupOUrQXrgrVslmygOfLl5L+pr+DalLMY5XOWRXo70KtMeLnDslVc
	 ZcBNzxsC9OMXCNjVbLVE0V8SXdd8RV5+YFlZ+ZUNo5zyliiMV4w+htUDOLKOoRn1cUusq
	 ogotBqiepwYl3i3xO4hvpXu6fzZzJ5wt5xwSokEhnYTG3D5hod5j79+EtbPvRt0/5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415550;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=8jscNWX+lyozvh/yVMTvA0HgiOVCokO10NemJs26HG4=;
	b=wJgWN7d1xuIVopSxT2uEcqX5lSqciKlyfCAIW+bVJLFACr5+34CsDc0KwFRI9UV7khrk
	 GFRr78QXUCK2Sfg3wS/7pPR69seQAYHnfdzWY9SrToZ4bWjjCN7uQP9q+IZRlBbBkYvSh
	 z3LcnvrYGnvseStQDNdB/0W5qg261yNwFlYn/pK27yoQcws1Gzgwhx/qijYLZfMgobq+6
	 GJa1+56VdDoL5cDQsvlbohlWCMpMIqKiiuqBDolgmzFWU7m0kXzpOcgNPUBV4ZZWvSopS
	 m4etPNyO7mCuskvQ45D+YIodA7yBGyWiVVNWacnicMsbBLMO9wfYj/CgOG3mn2pqE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FM+TCXjW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627D0606A32E
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FM+TCXjW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797415548;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8jscNWX+lyozvh/yVMTvA0HgiOVCokO10NemJs26HG4=;
	b=FM+TCXjWyG1LkitX9rXQ145YtYNhEQvF7n3gVC7MpJ7Qgn+bJXMJU990YGBrbigxQHigkl
	/GY8ZR8+yt7NbjUt94chPm2caT00SfB8wUH8Cm+Qms1Z6c4HFg2OTqAtFGWATryVu1PDWA
	JntRYKioohoFIO258cw/30YdmRzAiEE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-616-YCYNQ5fGNiGG3w4wXVoyYQ-1; Wed,
 16 Dec 2026 10:05:44 +0000
X-MC-Unique: YCYNQ5fGNiGG3w4wXVoyYQ-1
X-Mimecast-MFC-AGG-ID: YCYNQ5fGNiGG3w4wXVoyYQ_1797415542
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 54BD019560A2;
	Wed, 16 Dec 2026 10:05:42 +0000 (UTC)
Received: from jbenc-thinkpadp1gen4i.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 116923000707;
	Wed, 16 Dec 2026 10:05:38 +0000 (UTC)
Date: Wed, 16 Dec 2026 11:05:36 +0100
From: Jiri Benc <jbenc@redhat.com>
To: Wentao Luo <luowentao077@gmail.com>
Cc: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Edward Cree <ecree.xilinx@gmail.com>, Antonio
 Quartulli <antonio@openvpn.net>, Wen Gu <guwen@linux.alibaba.com>
Subject: Re: [PATCH net] vxlan: fix NULL deref when joining a group without
 a socket
Message-ID: <20261216110536.787b796a@jbenc-thinkpadp1gen4i.rmtcz.csb>
In-Reply-To: <570e250d-cc98-4b43-94f3-50e6c112789c@gmail.com>
References: <b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com>
	<b3682f3b-f895-4843-815f-7f8a09530ba3@suse.de>
	<20260930080353.0ccae75b@griffin>
	<ebcfbfae-7bac-459c-ac2c-2a5ce2a39aa1@suse.de>
	<570e250d-cc98-4b43-94f3-50e6c112789c@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Wed, 16 Dec 2026 17:44:02 +0900, Wentao Luo wrote:
> At d074bf960044, "external group ff05::1" was already accepted without
> vnifilter: before it, vxlan_sock_add() failed with -EAFNOSUPPORT; with
> it, vxlan_sock_add() returned 0 (vn6_sock == NULL) and vxlan_open()
> immediately called vxlan_igmp_join() and crashed.

Ah, okay. Please keep something like this in the commit message.

> v1 was misleading by only showing the vnifilter splat, and f9c4bb0b245c
> would miss older stable trees. Unless Jiri objects, I will keep
> Fixes: d074bf960044 and rewrite v2's commit message around vxlan_open().

No objections.

Thanks!

 Jiri

