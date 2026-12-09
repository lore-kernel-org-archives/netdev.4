Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844282;
	b=QcusTrNxscg2mVqENgQmm8Wf8IzUkl1rztQHVcW5NlKnJuqfQST7N1WC5sRO8/AgZ/9l
	 DEd9GUk1wnPMgT0V82lwVRBGMLCz9zMh1rCRrzOd3rDOlSfP1726wFFNqoIb3wd7diiKG
	 Ryj1IrYXaI1+4BzBsmqw/DsRqe7qKkCpoCEt+8upiCoPu9bSgDqdS36QHYOC5UQGVPDHu
	 hTnv3M4oTdP4LNDzcOn7Eu2q/tcFGC1+mAEiYVIoqmydcOe6Kixxm+BNktpi5cuQqL2nb
	 bRC6yI8wYlMbIaNTaJ6ziYUl1zwczaV8kmqtk+pfn6p/ndk7GUixsC77eaToAsahm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aUlYcV2yHa/2nG9K0EVxUG/TNquuxpZSVLo5EGf8l0w=;
	b=Mc5Wu9Ch70b6l0cAc46SfWnRDPyFLxGEpxGL81oaNsNYQVKQfiMDdnJRh3QMhjRVzlYB
	 bvQzMNNNdTpA3BfKCB+qPsZphFqHB8EFzolJp4X7WZ4602fw0AmdncFXdUXvKeTrBO8EW
	 3/NRS6BacJVP1kVzpauWpPFIw2zDDMTOaA5EmxdGcjJMJSJG+d4+OlxUXGPZLRwMTbEsf
	 /IBEOnDQVdk6OmtbjSIbsfMZn5P2reafaEHDHhH52IWKGW8+PNptOgMceilGoP4r0oR3v
	 AR1OvK41ni5y6RBZ2FNgfNpkC36/YXbNMmqrB03UEMRN7x45XWwgiagNwiSQueQZhNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=QGKX5qVM;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E505606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E505606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=QGKX5qVM
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xbNHH-002Zhw-Nu; Wed, 09 Dec 2026 20:24:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=aUlYcV2yHa/2nG9K0EVxUG/TNquuxpZSVLo5EGf8l0w=; b=QGKX5qVMh0/TkfUmivq8ssa1KA
	C+9EqQu4qBvertECMpI8+p2xfphqi4NadIOTlX0khO+fpB6X0akmawY7JCmAcTdWvQRgk3aJMGCEH
	7gYaO2DwyzrUEnX9KQhk53SZ50JU3CGsVm1twR/0IazGAijff5mYpgGfNGYfb6CUVjnrwtTLGbfhv
	lsfVJFOvFyJl7uhERH/mvz9e61KXcpaa94lN5J3e586sCF0wLrWBBgNb3TtNInu52WtZtqepdYXEZ
	pkUbvqmEZAv35e0zVKxtA7fpk7aHByDNlNJ8KqBo5zGIWNeGXYUiBCKcIInrE1wI29E9SuoHH9V5u
	TmAREU2A==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xbNHA-0001a3-NQ; Wed, 09 Dec 2026 20:24:28 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xbNH9-001aQy-FZ;
	Wed, 09 Dec 2026 20:24:27 +0100
Message-ID: <68572056-505f-4f8c-85af-1c1030206f28@rbox.co>
Date: Wed, 9 Dec 2026 20:24:26 +0100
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
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net 1/2] vsock: clamp SIOCINQ count to INT_MAX
To: ryosuke@ikotaslabs.com, sgarzare@redhat.com
Cc: bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
 <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
 <d7e3373f-6ac4-4b86-9c7d-c34c75cd1a47@rbox.co>
 <CAN2NGG7PPMH_9K2K-MJtVmEee_dgCPFT9FA+PwMhrPHeM5nbUQ@mail.gmail.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <CAN2NGG7PPMH_9K2K-MJtVmEee_dgCPFT9FA+PwMhrPHeM5nbUQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 19:18, ryosuke@ikotaslabs.com wrote:
> Hi Michal,
> 
>> Hi, are you sure you're fixing the root cause? This seems related to [1]
>> which remains unfixed, as pointed out by Stefano [2].
> 
> They are related in that vsock still allows buffer sizes above INT_MAX
> (up to U32_MAX on virtio), and the global cap question from [1]/[2] is
> still open.
>
> I'm not trying to fix [1] here, though; I see the SIOCINQ wrap as a
> separate bug at the ioctl boundary. Today a socket can queue over INT_MAX
> bytes with valid buffer settings, and writing that count to the userspace
> int narrows it to a negative value. A global cap of INT_MAX or less would
> prevent hitting this path, but clamping the output fixes SIOCINQ today
> without relying on transport or policy limits staying within INT_MAX.

Okie dokie. My argument was that having > INT_MAX buffer does not make
sense in the first place (since we're integer-overflowing sk_wmem_alloc),
but maybe such clamping is legitimate for non-virtio transports.

thanks,
Michal
