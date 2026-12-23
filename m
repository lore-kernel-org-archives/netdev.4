Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009529;
	b=uzhmsySnRFUirWwxZV8YwaXDFoAMs8vV8MKcIqdZt+0jhAZmdBDRHH2H140XfV5d+xxt
	 BDvCsrdNJRSpS/OBPt8SdCvWTmBo0LKqYMMNLzx8rxu3l56tZ0mBSjjO9izjtsDwhrsuE
	 L81U4vXzRwujZpyrsSQ/0Cx4BaRKZ9c3NU9/RlqlSnrxaPtyu18dVn7xSHNppoKy9AM1e
	 D9KPdmzD4Xqb7zHJWmAcUmEpcRP3/O0dRwINoPkA8azv28Au/uHKwSdSnRo1G8HSSHItR
	 AzSkj1I3HHe83q71YY4KTCAancYvFtbBqsUe+ozJzq2XOLO8db9i9PvbCIBJYrbrMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009529;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1nxa7Kfabm+wqVYeatyhuTdX7caiBvUTwwrNcF8vjFI=;
	b=Srjprro4Az824JajKzvzzKomT61xCLeoQnwNwU5S46oDrzZ/AF4fNY8jmPAEd0/ASeEM
	 arLGOEuHlqkWHZnkNaPnZp6Xmk2sbLtJH6y5u8UN21uloskpZsyTOWcPQHU2qYFGDo43E
	 k0iBB2Sw1QRzENmDHQvko6m7Q8sdvkIWEbrER+Q94fpMuSKTpm/u+cMDvXqE14M+6Mf+i
	 VaIP3ODH8Gpm1T1pGCPN7WplFDZP2VwwJspYhGoKiRYIS1kkbE1SY/2Et8+H2hbEA/wyB
	 znJCUneuAVPKlkqQjvBM+jmYCG155Myze2j5HND4+nw8Q2Ls4sm5Xa1N6XlUnKndJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GavYbXhe;
	arc=none smtp.remote-ip=91.218.175.32
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDE3606A69B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDE3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GavYbXhe
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WT6D70D4gu9JobxSZrc73/VVMFSkZ8SS6THvOwXaCE8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798009523; v=1; x=1798614323;
 b=GavYbXhenKMF/UVJbdZ+F1Lkt24LxtW2BvS63BOjed1PMInu4XmpUJ1Y5mtna1DM3IVYaNED
 FZZI/+4LiuZlKyxbDKq5yAnbtqSkQ0t0UQtLqzC/IrQa11HPfIV1kuLQMG6okC3DwGvpx/JxI6/
 fWJk1eHBWj55u13rFaEF4pfc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bbb6092d618d1236;
	Wed, 23 Dec 2026 07:05:22 +0000
X-Mizu-Trace-ID: bbb6092d618d1236
X-Migadu-Flow: FLOW_OUT
Message-ID: <dd073389-30c8-45d3-bb2f-fbb3ad6218f8@linux.dev>
Date: Wed, 23 Dec 2026 16:05:13 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] net: bound IPv6 checksum extension-header
 walks
To: chunjie.zhu@citrix.com, Shawn Shao <shawnq1@163.com>
Cc: netdev@vger.kernel.org, Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
 Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>,
 xen-devel@lists.xenproject.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
References: <20261222111553.216693-1-shawnq1@163.com>
 <20261222111553.216693-2-shawnq1@163.com>
 <20261223032608.121059-1-chunjie.zhu@citrix.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261223032608.121059-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/23 at 12:26 chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> On Tue, Dec 22, 2026 at 11:15:53AM +0000, Shawn Shao wrote:
>> @@ -6161,6 +6163,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>>  			done = true;
>>  			break;
>>  		}
>> +		if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
>> +			break;
>>  	}
> 
> Nit: "done ||" is not needed. When done is true the while loop ends
> anyway, so
> 
> 	if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> 		break;
> 
> is enough.

Right, checking done twice is unnecessary. I'd rather keep "done ||"
here to avoid touching exthdr_cnt on the common 0-exthdr fast path,
and drop "&& !done" from while() instead:

	while (off <= len) {

Shawn, for v3 please also CC the missing recipients flagged by NIPA
(daniel@iogearbox.net, idosch@nvidia.com, justin.iurman@gmail.com,
and almasrymina@google.com for patch 2).

Thanks!
