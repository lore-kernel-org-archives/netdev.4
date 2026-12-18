Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628338;
	b=Ez0NGqajrDFQg464BN+d5nX5AHSn5yZ7/k3w/Qq9MZ7eVMTl+h5ZR1l8y3TTdPEfmQFJ
	 JsUqyiDvznVU+cryMSkCwwMosfE7KHvxgwTm4CyX4sEyQxJmt0akjqrXFIexpEnfiZjXF
	 LCoRVTDttVMMkQtndDIXW57BMFwwXdx4kPmw4of6GVInLJoanHhZoE6nGC+mSC2tIoxho
	 cyEchkR6+mcFxAnItvUhg7VRlA4j/0zh0mQ3ez0hZA0Rd+RvIFfFCtKi25CwE2rM2eI6P
	 2RA25mvqBXkowtfq+HpmJRpobaVSLRx9pRjWCMm+IL7IdhVz3H61CefRkwTEJrfPNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628338;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fHUuJK6sg6MH0bwWoKWcyXegr9RLSsFiJKZxOLGuZ4E=;
	b=YpPcKdS2e4k6Uk3EQtsYPy5/448lW8mywZosWZkyIH6t27mReoAwyD9V3AWm2XnYOv2l
	 m/OZPur6c5nfsFHfEwMrfp/R3I2XSbvuV+knvPiqWOsP4Hgnp6NLuy1APdxDThgd5w+yd
	 lJ4G2NdRfd406op/yKQ5pJaeNFMslQ41AWgT6ZkSRVoWIuHHfbqy5c40Bh18H6y+YbsMM
	 thozeZsSf9iydqchY/H0XHPUPJzXu42E4wDXuIqgSsjztvkmFDq/ADbLiAtWjMH8VuSIa
	 0Ky/XVuClNaSLdd0gtif0xFlgOA+SGep3WEIQqnoACc2XCCWXhchlTUzSzlXUybKUSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCctgWgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50B9606A693
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCctgWgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4B11F000D9
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628337;
	bh=fHUuJK6sg6MH0bwWoKWcyXegr9RLSsFiJKZxOLGuZ4E=;
	h=Date:From:To:Subject;
	b=nCctgWgwQW1+QQ+85YBaoUxGu/I2Nl7I/Y+F4G2uuo5HV3uct/obcyxCFNOFQxU+N
	 WjaL83NmKu034uiYhan+HQmg6+zvFsL0SaMqW4CPgsbRRQTK2yKlJvyqe5EZ03Lu2S
	 HI3RNxAt9sAalAzeI3VY0g74Mp34Emz8HWOoCXByaXT7o+aaaFxSDEFVsXWycxYxWk
	 2AkIaElYt4f5qaXA+QIbIeXHYZSisT2fneuqBiiDOwSaTxrzalRYTN3jUQjg/LDOcB
	 RbEFR7dEy5FIpncsj+gV9LiBAlB8ynbe1/CXpUyhFVhwQDkJhz60W8wxIlo9Pe9jlf
	 xRHwyMPtrmTPg==
Date: Fri, 18 Dec 2026 13:12:16 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev@vger.kernel.org
Subject: [ANN] net-next is CLOSED
Message-ID: <20261218131216.75238d79@kernel.org>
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

Hi!

The 7.4 release cycle is wrapping up, and given the merge window timing
vs holidays we want to grant Linus his usual wish that all PRs are
posted _before_ the merge window.

There's a huge backlog in patchwork so let's consider net-next closed
already. Most patches in patchwork will probably not make it to 7.5,
let alone patches posted today or tomorrow.

Both trees are open for fixes of course. Since the merge window overlaps
the holiday season we are not planning additional shutdowns.
Hopefully things will "naturally" slow down for the next two weeks.

On behalf of networking maintainers and all users of Linux networking
I'd like to thank everyone for their work this year.

Happy holidays!
