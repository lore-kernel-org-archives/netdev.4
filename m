Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077019;
	b=nzPsp3l0WpwHSSGXKNGKHaaRKXZsu7dj/JVsV+vtYT6+g9kQT0GeYgR5anSHoUjOq0/+
	 XC6jDg9H5bLmJGGjYcshJqwGsT5bxR58CABxEs/1zGeVqNt1X8e0EYyIHXTonOHsKExKd
	 DadFZ6CEW17HD6vRPsNApzSWcUI+gzlVxarKz4nZ22fJtXMizuKhf0y53EM0JP6jWkwOl
	 xWiGu8wwXLxKkuQWUwXTYeeUtwQegjPx+xop/8hHoqww38LJ/HWme973Mnt7Oca7HZRKH
	 LrZ0NRM74Ysj8aNhB7nXF2jZt1YYei+bYU0N7SQkuMDoSC116diKjXdx0rt/K8cHfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077019;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1YuX9/zpBz5AT9WgV0+zeY9elyPeKV08ovXIhVP0pQM=;
	b=WZOBbyxDdop+JZDXxozOlBbxAAUh3vE2mXRRvSrXjWQe9JV240VgQD3/dwDTNyuElBiN
	 1HE2IWjeXSOa6rQov2NJCPiOdKXAvhPsz4BFK5WpNU2AYBfwvhIjP4vozROIqoZFrssFO
	 NYgAStf24eOScsSHGgJqI6jfStwDsHZzuw4DfdklVvVEIh5qjNq+YSm+LO7KHJK8jA+7u
	 Z0oxNBMn0IIkc55s3hfkiaIGB6R5ToQtZHvZB3wD9vVKxWJaE28Fsx+8+peivs06dODo4
	 XvyZ0glkDJq1eN8XbsPCaVg0ZQGtw3floLECu+j/yV5+Z7xF5MayieDhGuyWGDjrAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31727606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31727606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5b61d2c8ff3c11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1e5cf215-4583-45f5-a69f-da80b221b109,IP:15,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:1e5cf215-4583-45f5-a69f-da80b221b109,IP:15,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:5ce0981f9fc976d21391e32dfe632d68,BulkI
	D:261224095014GEBAUAUP,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0
	,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:
	NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5b61d2c8ff3c11f19a56ed5b684f684d-20261224
X-User: zhangminghui01@kylinos.cn
Received: from zmh-y9000p [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 466904593; Thu, 24 Dec 2026 09:50:12 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: Inanna Malick <inanna@recursion.wtf>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Davide Caratti <dcaratti@redhat.com>,
	Pedro Tammela <pctammela@mojatatu.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_nat: release goto_ch chain reference on kzalloc failure
Date: Thu, 24 Dec 2026 09:49:26 +0800
Message-ID: <20261224014940.77942-1-zhangminghui01@kylinos.cn>
In-Reply-To: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
References: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 01:35:57PM -0800, Inanna Malick wrote:
> If the subsequent kzalloc_obj(*nparm) allocation fails, tcf_nat_init()
> jumps directly to release_idr: and returns -ENOMEM without calling
> tcf_action_set_ctrlact() or dropping goto_ch, leaking the goto_ch chain
> reference (and keeping the chain pinned on block->chain_list).

Hi Inanna,

I tested this patch on x86_64 in QEMU/KVM.  I built the unpatched and
patched kernels from c7e9456f54e0 with the same config.  The only source
difference was this patch.

I used failslab and fail-nth to make the kzalloc_obj(*nparm) allocation
fail.  The filter had an act_nat action with "goto chain 700".  With
nth=48, tcf_nat_init() returned -ENOMEM in all three runs.

On the unpatched kernel, tcf_chain_put_by_act() was not called.  On the
patched kernel, it was called before tcf_nat_init() returned.  This
put_chain path is only used when kzalloc_obj(*nparm) fails, so the test
covered the exact error path fixed by this patch.

On the patched kernel, tc-tests/actions/nat.json passed all 27 tests.
A normal goto-chain action could also be added, listed, and deleted.
I did not run the other tc tests.

Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
