Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841676;
	b=uHSqQJTCFSkG+vD2o6ugrIPQJDFcfiJciWUqSyyoZZjfU3H+wDJjkNAZ8sZfh1pxD53s
	 iAbabZ6/ZcS08HU+OyN/D00a7L0QX61wnc+bIgqIjKdYCmcJPg1vQeAeRvu2W/xF1N1l4
	 oaynYUF8xl5VpAWWCrHfphzwSI71SGiHLIpbrrPtogUwzx3SpeuZzU38Io3oEuRVPyCzv
	 vImJ8/cqWySpgtk5/aBue/2oXARlXweptvMJge+DW4/UYRO2Xnj1TfJSqS6h3Eze+fgQt
	 MV6uBMNLiGMTUEpL8cvVFcOmK8qsVN7pHkluuUqP1HBSR3bY83gZFFOzet2wIpJG4gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841676;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Date;
	bh=S+T9lXIHnWc6F1ET8NSTWPseoxjIVaaP1wtqoywZils=;
	b=1Wqlh4cyYWFQk38lI/9A4QWVrFxTf/kHAQzyF5BZ0X68rYiSh7Wm2Z1XZmWRxi9lmRDe
	 JsRDfss+k2g71yqAhDURHF17a0hD7d28NKDXy/Ds07IfxYW/qRzDdZRx8SMJF3VWaGsDl
	 NFHgQWysnWn7t33JQCpn8WuPj0khZ8Wkh1R1TgXgECHywsZHui3nU2dOLtmzg2Mt0DN3D
	 qQfI0vbqxG55ho/2vRZq3ClpsnwC6qK4FDBbMLJe7tc6C2pA6aYwxxfRfWDY6FyoJQAe+
	 sdIGyzCs7PrF99zUzmz/uJ2zEkT3MGrZnrJbMV8TrtB5aEJtc06h+DLNEcYaxcFaDpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gUeVwTMH;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900E2606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gUeVwTMH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797841672; bh=S+T9lXIHnWc6F1ET8NSTWPseoxjIVaaP1wtqoywZils=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gUeVwTMHidIZofA1s5MT0T7YcvxugVHt2JdccoSHvJTaRIGjoFDbLOVXml68l5J5D
	 jrQKyZ2ALFaFbzSBCTpgB3YRTQxKinbhSUCt3rtHqwMImQscpmbwTUNRrAIYEytmMG
	 xk1HgdvctaxqENw7tgCNwiVEpOBpFEgx27qZ/0uc=
Received: from [192.168.1.81] ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 6F13E60D; Mon, 21 Dec 2026 16:27:49 +0800
X-QQ-mid: xmsmtpt1797841669trjk8kb07
Message-ID: <tencent_5C8D4FEC0C1C909C6302159A750901F84008@qq.com>
X-QQ-XMAILINFO: Nvot78Ae2aER9mSNhZf4+6BIlitOmFq2wtWNDIE073+hfHYsXN0pGBmqLTBsot
	 QzK1tj7Q64Cm5X/Iq20ULSn4vpGLTT1kLMNtosmlt3pML9niTMSKCXFd3ozGjak0ZejKoK5GbAow
	 rzZHT6I5BQ4q0XVqQpfFekUyDMsvURjAElDszyBxhsN4d+qXXKEGid/coTl+Omls4R/sMu8eRhM/
	 8gakJYpETvdkFLM+UYzzBel4DClBeKsUtytXD5TYm/XZ4BYvAZQMuoxxkFnjAMj6aP6hHN8NKWV9
	 xwZDL77rjOPTHhHidiceul5wrwQROvzCqx+44D2RHpnKTHlh4joDVat+h3FtEZ6rwtCrsY5plGvB
	 fJw89Sg14W7bO9wxu76xp8WNqmv5DEt7L6p6Qh2cZqCFd7RDIHid0yJiRG6zs/IXEmUt7TCqC6OZ
	 W4zLFd6f7URKVF+8bmb3KAdEsm6CJCz3cxfszS0BIUQq28jyMOh7woXDXv4Mf4QrqzQSGWz4WM5z
	 wyNygfUfuqFTmwCuy9kHXA0OT7fZ2iWXLWIMPIbLEEcGoq6EDHUOQA2XV5IyyBTgyWszh/PQTJKx
	 XJwWxycNoKeeWYay2exG3bCwJvBjJQ0frH3T+RLMCQcyaOM2PkNqsut1S3dcWFmWeCQK3B0BeeFe
	 iujqUj6Tf4P98w/VVjh+evcUH5ydUm0T9yVgo4009oCG40KUQ825Tev1Y4NC5jNp7LA14MY/c2Nn
	 ollRRJ8pq7XnUjZnrUlsineu78Ne89xzy+XCNW6t0897RxbH6mqjjc+aDCXcDKpC5jsM7Dsxu+8p
	 iMYO768swvEWJ3U+seXwpqRiQB/IBMM5Y544gmgeXmCpWcdwujXen8T0A9x/lZeT1y7/iwYAxYjA
	 m/eOStUZL6BcMadFkIvdDvIglZfjiTdw9lcfi5Bl3IAGBuTE740Ltfgz/OG8NQlM5mJ/LALtcJ/3
	 6/J/ovIypOGmPPUCtl6pYRHuN7PCz6b0X7HRIBezriVSwujGtWq/dDM5nVVBd9ZB9p0uljJkNJeS
	 alJVRgGAO18Oxpa8G9Um8JKrk85XIvm3hJKHMZt26qmtVQt+/3Dum5xulvF0RWPwg9G2oV7TyTV4
	 w8JCETM+aosixzCEE=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: netdev@vger.kernel.org,
    David Ahern <dsahern@kernel.org>,
    Ido Schimmel <idosch@nvidia.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Stefano Salsano <stefano.salsano@uniroma2.it>
Subject: Re: [PATCH net 1/2] ipv6: sr: enforce RFC 8754 Last Entry and
 Segments Left checks
In-Reply-To: <20261220213218.de5a6a03dc4d39e8e898ef1e@uniroma2.it>
References: <tencent_1343049835831372F0C71BC1D94F38043809@qq.com>
 <20261220213218.de5a6a03dc4d39e8e898ef1e@uniroma2.it>
Content-Type: text/plain; charset=utf-8
Date: Mon, 21 Dec 2026 16:27:46 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

Hi Andrea,

Thanks a lot for reproducing this on net and for the thorough review.

Given the compatibility issues you found on patch 2/2, I will split the
series and send patch 1/2 on its own in v2 so it is not held up while we
work out a backward-compatible approach for the destination address
check.

For v2, I will address all of your points:

- Document the user-visible behavior in the commit message (packet
  dropped, Ip6InHdrErrors incremented, and ICMPv6 Parameter Problem
  pointing to Segments Left).
- Add how the issue was discovered (including the AI-assisted audit
  context in prose), how the fix was tested, and explicitly note that
  reproducing it does not require a modified kernel.
- Remove the non-standard "Assisted-by: LLM" tag so checkpatch is clean.
- Reorder max_last_entry above accept_seg6 (reverse xmas tree), replace
  the S09-S11 reference with your clearer comment, and drop the
  unnecessary (u8 *) cast.
- Add a new kselftest under tools/testing/selftests/net/ exercising SRv6
  HMAC validation, including both valid signed SRHs and the out-of-range
  Segments Left / Last Entry rejection cases fixed here.
- Run scripts/get_maintainer.pl and Cc everyone it lists.

The pre-existing Segments Left vs Hdr Ext Len / 2 check is kept
separate as discussed. I will send v2 after finishing the selftest
checks, and reply to the patch 2/2 thread separately.

Thanks again,
Yunzhi

