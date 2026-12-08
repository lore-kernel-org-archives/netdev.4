Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769541;
	b=qrr0dTdxemdNKFth4StZFP3UGujTELtPsy+rZ8HHOCfVjIxpEbSUYZlcHZKzc4fc1eH1
	 uX0CPSpbB5fYnnwqoWUco4PPEZ0pPDENkb3SWPPKrWk3Ry2qqnzb8ruwMeiTVQzYSXFWv
	 CWg4nl7m7o0QQSQiHfGwiRHkx01naif0N3Mnw6kue2xFb9wlxFRd8nymwxOAB1VBHC+G9
	 ka6Pe68H2AzqtSSyDnXMljqRQA4J7Ha/9g6c7dtMykODieCSsi2mMNZttY3wxsTHVYYN9
	 6jlcUhExQ0TXeyx0yyzfSxi9teDvMSsWjypTjDTpckKIbZvKxz9j2nahxQsXwAUkD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769541;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iH/hCyiRioJDpy7NEm8F4r8WiK/JbGEk3YEZl86uTSc=;
	b=aYcoNM7/CSF6y/WMr/WsL9TLnM940R0X207jhgSHlmj/ARcIkGl7Qx4KSJo3pB6qcAZF
	 0mM34+zE1EaxKKcB4Wbm5ue7UOM/SA60r6zYg0wDAJVjGVa8G/lh+UAO5uYz8SqmY1jXS
	 QX2xjbzAXfJlxWltwEp8A8P36bK09BWiywiQYeGRCIbeUi77b0KCGNCWeoY2VTrGWH1/W
	 0rDT/yhJhRdNqQWY0+/oF1bVabUNzueaPSD4M7U+qhl4PvZcFqKXDTow3/xU94IA3aI7m
	 DdLL9vJvM6rPxZS5VTsce/krb+MKwvMzf0gW3lahrikjBJNPMbbadig3rNFhw9Kelbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WFRZ/pwR";
	arc=none smtp.remote-ip=95.215.58.148
Received: from mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BFD606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 22:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WFRZ/pwR
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i2dgM220K8kmcFt4BjSbzeP+pyfk+c1Lph1DNKHXS9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769537; v=1; x=1797374337;
 b=WFRZ/pwResQVpgvm7rqtyY1RBkFKgF6JUTdA/Odf7h9q9mD2m/nIYfhh2F8NMfNkxwLn1HLF
 ORLx+UGxqQKCW7FWCHD6bUxkGBCv2Tp0iA7mdLTQ3MrHgjPYQyg3jJeHfdNCOfGM3VpK0XYTtz/
 7aejxyh1XyiUrD8zHl2jBtkg=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3343c85f780d93e4;
	Tue, 08 Dec 2026 22:38:57 +0000
X-Mizu-Trace-ID: 3343c85f780d93e4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:38:54 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org
Subject: Re: [PATCH 1/3] netfilter: xt_hashlimit: don't fail reads of large
 hash buckets
Message-ID: <axiG4KuBIkm04HCf@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-2-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-2-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:32PM -0800, Usama Arif wrote:
> dl_seq_show() and its v1/v2 variants print one hash bucket per record
> and return -1 once the seq_file buffer is full.  seq_read_iter() treats
> a negative return as an error, not as a request for a bigger buffer, so
> reading /proc/net/ip{,6}t_hashlimit/<name> fails with EPERM as soon as
> one bucket prints more than the first buffer, 4K with 4K pages.  With
> --hashlimit-htable-size 1 and a larger --hashlimit-htable-max, that
> takes about 60 IPv4 entries.
> 
> Return 0 instead.  seq_file then sees the overflow and retries the
> bucket with a larger buffer.
> 
> Fixes: 683a04cebc63 ("netfilter: xt_hashlimit does a wrong SEQ_SKIP")
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
