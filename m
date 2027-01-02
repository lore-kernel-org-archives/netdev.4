Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922808;
	b=Q4fn3KSS8FVUs3xNJDViBHCgp4OkAQSK3B1szndSFf+whhO9d15XV1JiN1fYirnSO3so
	 UwWkUDQiabnGcxgUTTshbyo7j+W6j7MnT9Vq/0Cs3b6K42bEPcaZItAdOHQQV/rFLMt2e
	 4b1eouYhF27vIVcfnd4T4uFdwlUQyx5y2/KxZizGaNBP/KnA0iyO4Oj8d5HOchMYoBlTu
	 bdNmitKvkui7G2+DAaB7ZXwxJaqAcST0+WRGWyejr/ocLLshUPYopK9Qwaqgs6WJhWr5L
	 i5lcYR1Wu2hi0YfD8Q9Qo86Tbt/qMBgzyMApEcGu52dgDo97glI45s+KTMShxY1Gb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M3WdM+1CWXVda6J1XFNX9mAUiaS1EL1qvFwzt9wlFX0=;
	b=aY8LDqOa7rTJW/P0tzANJC/OYNOevX7sz+JEAr/I2xPGTbJyBlV8qdZtZO2fSCQXPfzZ
	 o5qLfNM0tITWSYdCXdAgnOZkw1n6ynJQ01E+NP5se2R6Yr8rJ5Xzb3ZxVpEv5EDCG+hCk
	 FKbDnVB9o0txEql0G0gUromCaFH98by+dPQ6Fva1oTte6+gSPl+rGG2nVH+ZSuax6uffE
	 Z7WsvDY2F5QzWBChQtCQHmM1/nGdm0HdY0WQjOv/mljz7dayl3+gaLyETNYWXeB6UPghT
	 pOP/5Y9O/edd9oW6713/7UD14XK5uWV4dlEIYMS3u5ZqHa8nKadxSvOrQdeIID3nO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0BM7tEo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498D8606A31F;
	Sat,  2 Jan 2027 20:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0BM7tEo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7641F000C4;
	Sat,  2 Jan 2027 20:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798922808;
	bh=M3WdM+1CWXVda6J1XFNX9mAUiaS1EL1qvFwzt9wlFX0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=V0BM7tEoe+2IVRtMoLXTyUragSgjaXrgSDkAvD1glN0f+ked9sIHPO3uj7Ge0TL9C
	 e4tK+KPlvX5NkLWEdLfZ6rkAbUDlOekc0uOB2eVLN8Mbgb2p6bdHk9633eyZO8hoqz
	 vtSjxTzNjqkXDFnBsaVekRa2o2yBYrr5VVsOCTZei02NXeWT4Fo8s4+CbbZmsmvorz
	 rNFSh6ln/BASSID56+my+oPvb5Ux4Lv9wWrduQq3womfbA8VIg1DMS4huMz1VZZL3q
	 RhUdL4GMASJkWPrBLK96dF1zKrGtqMCH40IBmCuEOATAs9D8uiM8mqNXvsJrO+kEyi
	 71weitm3v3YdA==
Date: Sat, 2 Jan 2027 12:46:47 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko
 <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Neal Cardwell <ncardwell@google.com>,
 daniel@iogearbox.net, kernel-team@meta.com, Mykyta Yatsenko
 <yatsenko@meta.com>, bpf@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 0/6] bpf: tcp: Prefetch sk storage before
 TCP transmit
Message-ID: <20270102124647.54dba227@kernel.org>
In-Reply-To: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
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

On Thu, 17 Dec 2026 09:26:43 -0800 Mykyta Yatsenko wrote:
> To: Jakub Kicinski <kuba@kernel.org>

Minor question on the cacheline move but overall looks fairly
unobjectionable so FWIW:

Acked-by: Jakub Kicinski <kuba@kernel.org>
