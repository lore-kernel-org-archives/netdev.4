Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710687;
	b=kQ0ZfOBTjraZWAIUH0NX039fNR1WVdonHW1+jhZgFxQEi7AJLU73kR8hqdo9X3Lgwfaz
	 15dMwcVLiYeFnoI2uksViX6bwKt8sENHg0wAJD1zyLWD5/WUV0LVvqRsIXb/c2HDG4NXW
	 uei6Wh/oLjUsMfVASPzo5A431lyO/C0NaFFI3m9Femsdsa4H3ktd9ze2lpV9jumHmQZfQ
	 cfVAkHCRdjxv/sls2KFwCaPQCbC1T45PdEC4YFZtYDoAFgt6uAQBK1xxiUSdDOYOSOV0t
	 rRNRjoZsQg68IuIBe7QUcQxMJwbr27OEl9gCmXarKCxSZskQlewTSwYmZtK7m8+Lltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710687;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=77w4883um2FWCF+gz7sxfvJgAqbA0b7gv5NSJFN0e98=;
	b=wbAlqrT5t1d0pMa+ShWW6d4W3/NsrtBAnxRyF7/73j1BqzJmXpVivPN9vXhoNHYqcpwW
	 Sh2MMXiF03tFF27YJBW7B6Wg6V1V+yaIdTpn0XntOqy1h3/xho9EmF4+e3kxa6Vtk5TkH
	 Fr9uFmf27WQwbPqQn9VFJr3HxrRhV8WOHTllEIbIHPynmreiaULZ148fS2DRmnDiJVZXS
	 m36bJNJNw1RtFten0iGy88e1z14kWB8XjguckjrYFEdUnDsj7x8P+Bxr3fr6ebB1zr7AG
	 6EmXLxnZxSVPEJnxcR9BUJTrSvBOp8lBnvtKTkaERx4C+5EE8mi0meIj1iGdOyqYm4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rhu+pNXr;
	arc=none smtp.remote-ip=95.215.58.67
Received: from mta1.migadu.com (out-67.mta1.migadu.com [95.215.58.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C834606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C834606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rhu+pNXr
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pVNfqm4fFrQLRUQsjJUNH+M0+3Wz253urWPWva2wPVA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796710684; v=1; x=1797315484;
 b=rhu+pNXrCY7aKD9C8MVnC8022PZxTiX8lrIlkB3QTsgj5F/cxUeY8AJMHfF51mqZpLWbZ8qN
 l5pMCW8Pj199D/rBRMy445c7qyWfrkWBAO3G1Bjb/a/sHG29MSi2xQeA3u96cmeJsGbRJ6iadv7
 jVORw9gAIK0Vc5VFrLZt4egY=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c7d7b6bec1b78b3;
	Tue, 08 Dec 2026 06:18:03 +0000
X-Mizu-Trace-ID: 1c7d7b6bec1b78b3
X-Migadu-Flow: FLOW_OUT
Message-ID: <62467500-9ae7-45f1-9ea1-110c31b9d190@linux.dev>
Date: Tue, 8 Dec 2026 15:17:48 +0900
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
Subject: Re: [PATCH net-next] tcp: drop SKB_DROP_REASON_TCP_OLD_ACK
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
References: <20261208025420.405850-1-jiayuan.chen@linux.dev>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261208025420.405850-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026/12/8 at 11:54 Jiayuan Chen wrote:
> After commit 944ae66642b7 ("tcp: remove dead code in
> tcp_rcv_state_process()"), SKB_DROP_REASON_TCP_OLD_ACK has no user
> left, and so SK_RST_REASON_TCP_OLD_ACK can never be reported. Drop
> them.
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks,
Xuanqiang
