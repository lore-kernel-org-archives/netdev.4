Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327037;
	b=O6a0TEpixRj4/zsNmWTovgqGrCzPUPBsAmXDZ6ldWrNg1+fahOHWjBOgbdK1Bwq17/QY
	 QCi39Qc0GBleQ0f8UOcEO1RKcslYwq1ISsLSbIA5klqBPkQL5Ui3KDRWb8pyx1UjwL0at
	 OCXji50Vy9juoT4Mx7U8gajQeJ2DCFiYh/gRXr4WlBZS3Lcy6d19qoLO8oi/SmQ97CGZ1
	 W4478zLd/E1DI70m9oWUOMYnQ2z0GgKhA8Cfeg1zpk9GIFxkYVe7hD3WBHb5s53fGQwzK
	 b6AtHx9XvEhyz2kiE5u9B06h9lZbT81IB044Y0B5bix+5QEsXu942y/SyX7bmGjgv0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327037;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hJXzc8Aq+1ZI+tBLq8cyQWDoTMKAHm5aBYtQ4YThcl0=;
	b=4qCzy/RpKQ19DGTACIOSYZgkTEneSUZXB+dwSDc3+7mS5U2/M5jONPtJa6T3euT6otXn
	 l75ffjVTRyV86iUB7qv+kRqqIgshm7kfwwgTUTFi8B9ghxr9aDNIZUN5HIr6aIKpv4ekh
	 /lR+A/pVR9ulzEvIHz+KCKirRII9b3OPr5N6cJDuf2lkqUyVEKA3lXhKyNFXbapdkGBiN
	 PnnyhY2hoEFvnJ9d8OBb3H/7RCh3xFMmge2k5+dPakp46oYWJ99Z/4cnM0tZ+N2cf7BNf
	 QNtonAPMuHVRZPOa3EIo0C5ZiNvqC+26Ji06tphNE4+ieUFhZRgbL+Gx+9kDS/qknNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjjtKYez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640AE606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjjtKYez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4381F000D9;
	Sat, 26 Dec 2026 23:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327037;
	bh=hJXzc8Aq+1ZI+tBLq8cyQWDoTMKAHm5aBYtQ4YThcl0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SjjtKYezyxU5i/lYBkhZLxyFo8cqxS1e37KJbJUT3G0+FeSwAzRptudphM/HjRDpY
	 UJ7r02vDqzHaL4lW55c3jN5LKJ5BBH91pNFo3Tuxfj0F1OwEMpuU3o51i11k+OhunH
	 gjbSRVD9sIOTVwIAw0lwJAO23cKfisqBIb67MwweuRq8fouLKrwBBDCoHv6DJV9JQW
	 Ao4FafkyLY/knn+yzAwrCytAhMwF1xbAaFys4qSSWUhZq+7cNGdBBhqW4fVAeK+SgU
	 DiSlge5H2fPwUl/20LXX4zwWWkpTxkqgE6ACiMTDoAAZEyX2GBHEUTDJyWKcO05H0Q
	 Pz0iPM5MYvCcQ==
Date: Sat, 26 Dec 2026 15:17:16 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org, Thomas
 Lamprecht <t.lamprecht@proxmox.com>, jedrzej.jagielski@intel.com,
 przemyslaw.kitszel@intel.com, horms@kernel.org, s@tyryshkin.me,
 melissa.romanus@proton.me, Rafal Romanowski <rafal.romanowski@intel.com>
Subject: Re: [PATCH net 1/2] ixgbe: fix NULL pointer dereference on MDD
 event without VFs
Message-ID: <20261226151716.5ae15632@kernel.org>
In-Reply-To: <20261218222525.1015951-2-anthony.l.nguyen@intel.com>
References: <20261218222525.1015951-1-anthony.l.nguyen@intel.com>
	<20261218222525.1015951-2-anthony.l.nguyen@intel.com>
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

On Fri, 18 Dec 2026 14:25:22 -0800 Tony Nguyen wrote:
> ixgbe_check_mdd_event() treats every flagged pool as a VF: it clears
> adapter->vfinfo[pool].clear_to_send and pings the pool's mailbox. But
> PF queues can be flagged too, and ixgbe_msg_task() calls it on every
> mailbox interrupt, also with SR-IOV disabled, where vfinfo is NULL. An
> MDD event on a PF queue then crashes the host in interrupt context:
> 
>   ixgbe 0000:01:00.0: Malicious event on VF 0 tx:80000 rx:1
>   BUG: kernel NULL pointer dereference, address: 000000000000004c
>   RIP: 0010:ixgbe_check_mdd_event+0x124/0x160 [ixgbe]
> 
> With SR-IOV enabled, the PF pools follow the VF pools, so an event on
> one of them writes past the end of vfinfo instead.
> 
> Keep releasing the queues of every flagged pool, as PF queues would
> otherwise stay blocked, but only notify VFs. Check num_vfs under
> vfs_lock, like ixgbe_msg_task() does, as SR-IOV disable frees vfinfo
> after clearing num_vfs under that lock.

Sashiko report looks legit at the surface. Let's try to squash
all such accesses.
