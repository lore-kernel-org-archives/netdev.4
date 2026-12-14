Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238533;
	b=BdwZGnvmriqScX9bIomiOiaBjiYGn9cFhLYe7NnrfR4hGqxmhqD9FcajXyP1kAsVhh3k
	 0TereulW1E0h4SSO8uudZgZMGhgrrpGq7HhMNwvRQsr4D16SGVoZnkHss3ZJ88BjLk9IO
	 9Zx2k4zBFJx4rSE5Uz1rs/2GluxJLQgxulpVYOBFcRD7H+pfK+o+e1yDejxSwb4mwL4pX
	 AKPVGoGX4reHWTukOe6dDMJU9gIzRsAvDpQye2M90Cd1RL8kA3xncxqMUoWsQ7VMPleil
	 Q8SFiK9VUE3f+qyvr53ZghNXsmpfFsB96T1z46xnHdK89e1knDZaA/jO2O2Y+08AKaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
	b=f1yXbCpqDochHinm46arwqPFijftoE1+nNVvjpbXaKy9YOdlyIC6vA5zC1EfpBjdjbwj
	 7y5ElUj8K4dZQ9bV9ti1MXfwMRP94qDPiL0a47K/cGqowp8HvrQfINOHBxEh1UrUYSLGX
	 wEx4dDiJKS7yhtI4ZQSa0PFFICPTTy7VZ+azUUfBhIUj1082BsC74HhbBSIP8U2mFE7UM
	 srcBiIrmpJd/v8X8IHfAkeGLPi4Xid7n5LOgz1+wLwV9Jd4jU9IFHjlHfoyCZVCSphoHq
	 JqownSmE2spp+TQmk/4+S1Epfwqxv2iJEzqGxYcGsFa7YhhvKQpQ3dzhv+VCxpbNt7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWrTlH1Q;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE14606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWrTlH1Q
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f49818eabfso20929085ad.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 00:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238532; x=1797843332; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
        b=UWrTlH1QNuPvM1knWiPRM67eOUsc3T8tmh3j+ep+3O4IOthLW4BBlGnAirkfcuGrLK
         P2gQYJ49JsfLuAPswUgUcLZqBRhAFesABWHq/yyYjsQcRGFzAa8CdOt8isVhzgdGkQes
         JOZYcKH0lk4S6rDLgDuOsbPU7q3PY1FL6xKaQSbNcNbTBoiIa8qVvZOJST07QeoYI3fv
         NbNo4PGc95TAQWn+0ILloSUXymYYYNRhJncVJuzGgkVjNnWDz6u/Nda1irj4c/bBLiEQ
         dH6gYwlk0wuS7oGUgcNnfe18waX+syx29DJjoSLKWYMbAdiZWsl1YfnUsPcb3aOhu+VO
         ddVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238532; x=1797843332;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
        b=pHgS056bx4cTkO7HqO3MplVVCWlovnubWE21FFHGbvQAo1Vcm6RTE7992ktx5kENG7
         LaotydhmIEMDK/RN5l9A3X1jkbFMt3OmybxemayA6QBDeaebR2bBKpl0lZGPo0Cx6EBb
         cKdozOnVttHU28d/ZhC+F62eo09kTKXwW2hoMAIPxkmBkTFB96q6Fwx2mFP/Q4e+segk
         hGTMS7Lv7hYwqRYrHoTruhh+u5DZud1+UD2cjLu2YPmFozV3/YZ/Y0NcIBtVpRVTtzJH
         KM1LzITmL5SOoGnOEOjzrs6lzvFlSgS5xTmN1gqpe0yRqqoWEvm9PZBBWWyOyYHDRV1n
         /fkQ==
X-Gm-Message-State: AB4q+uHRn4T19gDVXz3HlPA6NlqsjVJd+aJ86GCXRT+gLhTQJfSDVrvm
	MYhBVfh5PaWTv0ncaAJ2r6cQ6zetX3+P4WY7iU4AV6rN5VPul6dm7B1B
X-Gm-Gg: AZFdTZdFKVdSUizoleISb7q4we2tMI0+WWeORpWYz0HqqaMx/Y998axNLltDEGTQ/Er
	OtqrHBongZSlyIdK52DM25felGSvpc/3F5wPD5EwKVCsY71XFU+0BW1osjX+HVh/g8bTErvq5gd
	du3LobGA6FsqLZLgth0o9+WFY+xltJnzRB3ePXhuqQe1X4W2FhoKB/o+ITT7B0iyiEcNi+nFDIn
	CIu6QIaLtGHt7t1e8FTNoY2oLxfqtrf2GYwU8iRMwa/39eo47P6xj/5qkk5CKQTcPfXJgDA4FQu
	xA9U4eafVrYBxdmJqhuNuACkytVGJ9gTb9EwfPksxCvgK+7gTxa/W9qGuBJ81pvYc18KvBJmwBF
	XlvYTZ0LCS6vlZcsbLyYJqAspNMk6V0DesUppjqJWh2rrF9966BfKTvjl89HkOqsNgPOvo/Cd7B
	emnRG6jpH4dUfpMlph9SK43LpDlcObknacYNq//lGNtWgmoKDUsoe2VDlmyuLwYTaaZIbdeaYUI
	365f7W0l5VyfkBWd5qh6gLzISeCo45yuvhyGHa240BbFdaKEcWJ1D9ijrSq8GP3VJOddV04jBwq
	d79iAfHBz+WF/LXhztnAtPzpHldqVf9hTGESFKiH86YH/77jytZVgYYEtFWC5vlfvxk+tsSH7/G
	odMVNEhb0VdFYyg==
X-Received: by 2002:a17:90b:3f8f:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b8ea0198a7mr4898592a91.41.1797238531826;
        Mon, 14 Dec 2026 00:55:31 -0800 (PST)
Received: from ping1137.eml (n058152022233.netvigator.com. [58.152.22.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm16321385a91.14.2026.12.14.00.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:55:31 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 Simon Horman <horms@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject:
 Re: [PATCH net 1/1] nfc: llcp: fix use-after-free when purging local tx_queue
Date: Mon, 14 Dec 2026 16:54:52 +0800
Message-ID: <20261214165452.342750-ping-xuyuqiabc@gmail.com>
In-Reply-To: <1792999447.107874-1-xuyuqiabc@gmail.com>
References: <cover.1791171477.git.xuyuqiabc@gmail.com>
 <1792999447.107874-1-xuyuqiabc@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi David,

A gentle ping on this one.

  [PATCH net 1/1] nfc: llcp: fix use-after-free when purging local tx_queue
  https://lore.kernel.org/all/1792999447.107874-1-xuyuqiabc@gmail.com/

It holds Reviewed-by from Simon, and the two AI reviews (Sashiko and
Clashiko) came back without findings. Patchwork still shows it as
"awaiting upstream", and it has not appeared in net.git or in the NFC
tree, so I wanted to check whether it is in your queue or whether
something is missing from my side.

If it needs a rebase or a different subject prefix for the NFC tree, say
so and I will repost it.

Thanks,
Yuqi Xu

