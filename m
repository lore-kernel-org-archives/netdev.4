Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982204;
	b=RcF41aZ+pvlEO/DXsqnTKdv69wCHURMvQ7dnGXrtb4lhJQNNYiTowMFKRcfwNCNUt+DE
	 Ie8FcsHDRsCdGZCU3XALzn4LF62kg/obzjmErVs+ADV3s/PC4shQa0Wve7PFKhO6dkSMn
	 9IFytz6fYqOlqW4QIZk7Yds1AeqjmziAG0SsMCTxsxII5zlhsmrxg78Jx0rXotu2qd0Zu
	 WjNX3EmndMS+eLt1mDTrdeL6tRligpwIHwugBIkvKBjKkEvLvsSO9G2C6WVTmeTKOycym
	 JEY3/IB6PINjLA7pEXIWgkFmR6XLmlmHvimrvtKJ4T2cF2qdHWzBSNgEyDKLKbMXwNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982204;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AJVVTur7Y4SFNLTiq8BX39CjEikjEU6HYv5KlMRSOsE=;
	b=F5c/t5MRaq1xb5fTZiT1cgeeuk6LUzuxvOjdleZJV99j9KMcp0BS7AlIWOp6rd0JGhqR
	 vysgBfJQoDYyn8ynWvtfRaFmUC3sXIG4X4ky+d+J/XjcoZlHniYkBsKXCWooCvtq29vrf
	 D1llL0BMHJX2gW6Mqb1WfNNz+3Pu1VPdCIn/HM36FegZHZ/b393bcYNJg+BZB9V51ljsx
	 OchPgjFrfVOpMJ27K69RPELkzs5VDhau3lKL859VtlXh29hH2WZkXpl6e/jH656anKyfD
	 SEKrNBa6NuVJRgCL/Rp0LnP4OuY871ZG8wHIk5fsWsgOdJwVtdntzobbTnRnCVh1hFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FW7tj8ft;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CF9606A335
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FW7tj8ft
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zij7+n1VeO0pNdtHTiix4UsyVj/0Fh62jMUo0Ytr1sM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796982199; v=1; x=1797586999;
 b=FW7tj8ftbSMF1aVbTITtfuyQSX5K409fPpx11S0ZRGanJBtxczMuED4PFQ7hcYkexx3fW6Ft
 UByenNN3KPdEkcCk02qWAlodJStPKW7xRsId1tUAx35abmLn8vAgVIXB+NTEnd2erksTNazy67c
 aOZ54yiEbNYlg1/dgRUDfdhw=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 8308c0ffeac6f958;
	Fri, 11 Dec 2026 09:43:19 +0000
X-Mizu-Trace-ID: 8308c0ffeac6f958
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 17:43:10 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
	dsahern@kernel.org, horms@kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] selftests: fib_nexthops: Reduce run time to
 under a minute
Message-ID: <axvFri4NUKDXaagf@fedora>
References: <20261210114219.2103883-1-idosch@nvidia.com>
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
In-Reply-To: <20261210114219.2103883-1-idosch@nvidia.com>

On Thu, Dec 10, 2026 at 01:42:17PM +0200, Ido Schimmel wrote:
> The selftest takes over 20 minutes to complete, mainly because of the
> 5 minute sleep in the four torture tests. It is therefore frustrating
> to run as part of the development process and it also consumes valuable
> time in the netdev CI.
> 
> Patch #1 reduces this sleep to 5 seconds while triggering the original
> bugs these tests are meant to catch more reliably than before. This is
> done by increasing the rate at which nexthop groups are replaced and
> their members are deleted.
> 
> Patch #2 further reduces the run time by making sure that the VXLAN FDB
> entry is aged out after the configured 1 second ageing time instead of
> after 10 seconds.
> 
> With both patches:
> 
>  # time ./fib_nexthops.sh
>  [...]
>  Tests passed: 274
>  Tests failed:   0
>  Tests skipped:  0
> 
>  real	0m43.861s
> 
> Ido Schimmel (2):
>   selftests: fib_nexthops: Reduce torture tests run time
>   selftests: fib_nexthops: Reduce FDB ageing test run time
> 
>  tools/testing/selftests/net/fib_nexthops.sh | 124 ++++++++------------
>  1 file changed, 46 insertions(+), 78 deletions(-)
> 
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
