Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786123;
	b=sfMweC52TJ7Rh0bgBVH1k/fOhjajbzhDE8jBGXXPc5JP1Z1JIUsITfqhKOGfC9rw1K5Y
	 iY+nzz6L7r9y7XgmspT2AbrRHBqsI3PpPcaWh40mnxWRFpSKn2Pb2B50hRn/ktuEZ8P5S
	 shIjHdv16mk+tdKmSNDF3eei8CWsAhiA3yeEgxdfxtTJ7+GWzXaRNAappscjgO5xc/cIs
	 lD86UeLIChDipFjo18juHqempnjfVB4SwLvbS3armG4YXvGhjU75YDXaau+RavMAOzqXC
	 GSAvMeHQwF/bvH6T1sDHpxgMLR2RCAuptRdiIcjX6VJhGEU3TN9rMaS//24W2KvFcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786123;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dqw9Qt2zTYgW7K4X9vBYqcmtNoFFGzai2t7mXQdY3T4=;
	b=OAhAWaIlzTomod94EWrrClEfdX4h70h91FofKTjuYMOGJs7LUQWkW6ingvMnAb1gyIra
	 tlez+hk5QevLNe3CUspuSNgsOE+5wLIjZFzoIbHSkkWjS4at1rAIuyk9t5b2ZR/dS8gJV
	 rprHO/CkN9t2CdlnfzHawXgOZOnU84MquI9Cw+q6MplABJjKcmLNIltvn40qfnHXUiC8v
	 kiwIi8HE1oa6ftYhLKz91fpAS1z6DJKcZpO60Xn69Zt0dI34PYBhZULZ1wRdhEGGEIxed
	 cuQQQ1xxD6F59WQTySnu7GTar6xDrCxzL959Y7YExFSTjUepBX+IfEF7rqXhRnunuaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IJVhd9C2;
	arc=none smtp.remote-ip=91.218.175.86
Received: from mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFF4606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFF4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IJVhd9C2
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Dqw9Qt2zTYgW7K4X9vBYqcmtNoFFGzai2t7mXQdY3T4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796786120; v=1; x=1797390920;
 b=IJVhd9C2IwJ31CiazfYgXzev9OiG7IvuGe6ambZGk66dtrnEhvy2AeHdveHvDZiHrT44fad1
 uHR4WseG+6lmuC044Esn0NmrEU93STvjQwXGgPTccVa8n9VFnZ8StaJmLOcnz7448xZzQY8O65A
 NXkbFxWsUQv2+fW44rmrzx4M=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27d461ceabd45867;
	Wed, 09 Dec 2026 03:15:18 +0000
X-Mizu-Trace-ID: 27d461ceabd45867
X-Migadu-Flow: FLOW_OUT
Message-ID: <197245d5-7995-4353-bfab-1020b46b96ac@linux.dev>
Date: Wed, 9 Dec 2026 11:15:06 +0800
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
Subject: Re: [PATCH] skbuff: annotate skb_peek() with READ_ONCE()
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
References: <20261208142225.866279-1-omermetekaya0@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208142225.866279-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/26 10:22 PM, Ömer Mete Kaya wrote:
> skb_peek() reads list_->next without READ_ONCE(), but skb_queue_tail()
> and other queue writers update this field under the queue spinlock using
> WRITE_ONCE() (via __skb_insert()). Callers of skb_peek() that don't
> hold the queue lock race with these writers.
>
> This was reported by KCSAN in the rxe driver where rxe_resp_queue_pkt()
> calls skb_queue_tail() on qp->req_pkts while get_req() calls
> skb_peek() on the same queue without locking:


As the comment of skb_peek() says:
   You must hold the appropriate locks or have a private queue to do this.

So the KCSAN report is telling you that rxe uses the API wrongly.

