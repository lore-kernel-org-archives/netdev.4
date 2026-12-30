Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647463;
	b=2u//2Nn11z1FigzN8tv3773w4Ze+tWKAdbeDNwvn1djCCB8k/J5t4Skv1CLwOAZWRghM
	 JJmJyJLIzHFC3JEv4t98YDDVrtUk024W++E64TZWbH8OKmRBcjVHl3q6og0kpc3DxQPQu
	 7Dl4EyYC+lUj0fsNoe3ydYj+AJ4S622j4tRFOCSHjH+1QG5eBvEHONLBgYmcREWbeDu/V
	 44HOly5ZK3ICcI+3BH4+4gTa7Qn/Z5Edo+pSuPxL1PmNv687DwrwSMBcvUkWKKyreuwC2
	 O+d7P0GtHma3WGijkVcK4vBTRhv+eobAdZ7y3z4S/FzXCyK0OXFzPZdCrBdkuwzQrAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BACwr5vnCD34wAAJLdTzDoHjRSPqc2pj9G4sxUxdmWU=;
	b=UAzYxLSEuLW8osJzCd/ISbplK5RVKqmjqZMCAZcM0qmGzsVaJiTMyKTVOhCOxdABzZD5
	 qPP7isnFCzRbj30yvjjyMpyjsu5j0pM9eY0fgSqvWTKRcts7xYoMUipZUm1FePOltUBQ/
	 1lUcW8oo1p56E1rrg3T1C9Um+HGl1Hvgc5es0/ppfusLc3Aa5wgIwlXxIm+1kup826ZMz
	 0Bwr+oCal+pYonSjKclMlpZYxBfFIrykbDR/nBLm6fPAcNrbaefED9IrFX75C8XMXinDk
	 wjyqkuJmxC5DvZc2KU5W08tXwp65VNnMny7kJUa2aLCOX8xs+oU58Hc4//tcFc/8PIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TIc/4Eov";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEFF606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIc/4Eov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD201F000D9;
	Wed, 30 Dec 2026 16:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647463;
	bh=BACwr5vnCD34wAAJLdTzDoHjRSPqc2pj9G4sxUxdmWU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TIc/4Eov3AkFNq58r15bJPxQXFuGO0SPKozhqvvovgo4fUVOKXFV6ZXMFESxsSEZZ
	 3voDMjxO/+uc4LG9piV4BMgK4OVtIo1xD3ymASaTdB8cG5c8j97i+t3+QElH9LRt5r
	 fBKWbnEaD/gFbYZcR3/c7wxkPvIr9unZYLX+u/Ynm19syIzGwmpN0CuOIvpiBoTuPt
	 i1T/aisJIbyBmlveJBYdxcyl7/xhrpa98VZFZtk7UzfjWSRi2+uXxh9mrOIaIEduJl
	 u3xoZxAbN3Im/KlVXEHtYVs1byF/fRy0WmHYh+pxuguhaWFQkI9bnw14wYvYaFBtgy
	 d3xH+7TE19k7g==
Date: Wed, 30 Dec 2026 08:17:42 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net] tcp_cubic: validate runtime beta changes
Message-ID: <20261230081742.4576120b@kernel.org>
In-Reply-To: <20261224093647.671557-1-zhangminghui01@kylinos.cn>
References: <20261224093647.671557-1-zhangminghui01@kylinos.cn>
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

On Thu, 24 Dec 2026 17:36:47 +0800 Minghui Zhang wrote:
> cubictcp_register() checks beta at module init. But beta is still a
> writable module parameter. After init, root can write an invalid value
> through sysfs. cubictcp_recalc_ssthresh() then uses it directly.

the callbacks are also called on the boot time params.
So please remove the now-deadcode check in cubictcp_register() 
and mention the implications for boot time in the commit msg.
-- 
pw-bot: cr
