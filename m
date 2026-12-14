Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242041;
	b=rifXYrEzQqH7XwccE+g9U0aa1syak70xYXQcaXDdmxGiI/UuAMEK8FCs7tZDEnNFXBUM
	 JM2ohqtXWgnj0Nt22p85sJ48odXFnlXFZHLbUtvXUihQps2w2SjVDUuQUBddYwb+ONXZe
	 hvuA0ou+89CTARJ6T7riF2EiPyqMRJoRe4oIpuAjW3L6eiU3i6hncZdQASHim9JrT8E7p
	 EJC9q2HBu8EQDhZRUSmpg9tTfxsGWJG2GN/rouyAi5D6XiLdAfH3X2sODrT51FT7NCSPN
	 xuaAe+R9UfxI6nK3Obzum14A9MKc4/feX2j79XJZ3YrhHsvvF2YyDuZupfRB5NXQAhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242041;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Level:X-Spam-Checker-Version:
	 X-purgate-ID:X-purgate-type:X-purgate;
	bh=k/xL7J5I625ce1r+siJny5ANXqZU9Q4KNWWME5y3Boo=;
	b=PNnM0xGN+LjRDQGbUzrvRqq62ulNlXbrc5UN8TJ/PHTnMlXiLHuDSTPFn64c0AneLjho
	 SM/XQdI+HU4uORaNfnKqdBPZoCGuU/ahpVCZhtXSWxLMZoZG8yWx+b744zyTWLXrQo3rp
	 T51HdltA3EijA3eG24toIxsz0ktRbFAK0lfF6TcEu2dVRKEddgvsE2D+c/5zyI4tHSowQ
	 OXixJ3echb1Yu9jdeP5wPbAxhpJNxyTFXDZP3s0QhyQS7QK9TABbJ4eDFvmpsW5Q5Wt2h
	 HgBrudaXD7N9G1svLb3LyzZnlHyVMHHrBB03Gmnxubkw9fbBJlD+NWAnqXcDBJsrW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=I37nAexZ;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517D1606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=I37nAexZ
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=68227c712f=ms@dev.tdt.de>)
	id 1xd2kg-000000003SA-3Rcy;
	Mon, 14 Dec 2026 10:53:50 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xd2kf-00000000cM4-2OF1;
	Mon, 14 Dec 2026 10:53:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797242029;
	bh=k/xL7J5I625ce1r+siJny5ANXqZU9Q4KNWWME5y3Boo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=I37nAexZfV499kPohcMnw7QmsI25UTUagogZlBMRySbyfTsaQLJvEZFFoyxz7EP5f
	 C99uwYMVYRPybAPW2HTbXegDw1pD9FLXBLcbmKLlrR4uifthWlw6IBUmLMn80YTUoy
	 tVD05L8pl4yAptDmRwggLzwBWeblHW8j3Rh1sfLsXF+rsrti0jaYo9eFpbaLUxkQKj
	 0eO+BxO1lS2/3kgySFOT016YJ2PN75dKNxgFMEgycAdgRSZw+VYczP5yPlpyfIXx+6
	 nJRGdSlr54s6vU4s75v3O+NMocVATgQN16tPFJsvyMQbESPs0oDxtBAOQ+00ktabh/
	 Xj6BWrlovmYFg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 0FDD3240042;
	Mon, 14 Dec 2026 10:53:49 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id F0738240040;
	Mon, 14 Dec 2026 10:53:48 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 8C83E20C71;
	Mon, 14 Dec 2026 10:53:48 +0100 (CET)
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
Date: Mon, 14 Dec 2026 10:53:48 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: syzbot <syzbot+6f96d78f2147721f0005@syzkaller.appspotmail.com>
Cc: davem@davemloft.net, duoming@zju.edu.cn, edumazet@kernel.org,
	horms@kernel.org, kuba@kernel.org, linma@zju.edu.cn,
	linux-kernel@vger.kernel.org, linux-x25@vger.kernel.org,
	netdev@vger.kernel.org, pabeni@redhat.com,
	syzkaller-bugs@googlegroups.com, willemb@google.com
Subject: Re: [syzbot] [x25?] inconsistent lock state in
 __serial8250_console_fifo_write
Organization: TDT AG
In-Reply-To: <6b1d3582.52e61036.2cb50a.0012.GAE@google.com>
References: <6b1d3582.52e61036.2cb50a.0012.GAE@google.com>
Message-ID: <209874c358f664297872877a9d720bb0@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-Spam-Level: *
X-purgate-ID: 151534::1797242030-8F7F007A-791625E7/0/0
X-purgate-type: clean
X-purgate: clean

#syz fix: net/x25: don't call lock_sock() from softirq in x25_kill_by_neigh()

The report is about lock_sock() in x25_kill_by_neigh() from softirq,
which f984d2536148 in net-next fixes:
https://git.kernel.org/netdev/net-next/c/f984d2536148
