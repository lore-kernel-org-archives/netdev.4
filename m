Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615340;
	b=LFL5dM+WUxu4QmQkfVwkp8aNaa/ZFPVRNU7ucIh687Gs4uOah/QVw7gYRuJBZfvGxrww
	 TSyboS7m2EvhNmj0x/uuxKlMxs8kyTjCB6wVSKj8UVfbr6V8hl7qnLQ4sGuTbs20cB1H0
	 8pBlJFSbbomaPlDmkNr+lPPoEd85Fu6w9tHPSh4w59pxadHC8GixK6F9wpOUFA2mOJdfD
	 Uu50ClmIV1XlTtK3DYcW2dtWDqTFitI0rGn5w1AKCuDy2zh1zeEaUkF+O7IUSK8IhpR8x
	 hB9/hs7HrTrUnKI/iT33U1xZd5CBpj1S8veTWuGmPqu3K+jQgNE2Ct45T4cT7D3QNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kGUVDvGI+2+S2bx3gvyX3LIfq6xhaHiZZmjKN7g3Ndg=;
	b=st95Mfd2eeuxtMT6P0lyzM/UBilNWraduf0d+FFPCp+5SWLqTBzqk2RPo/aZd/Oqn2+O
	 /Q8URaYxWXBvj6BLjk2Og4ZK1LlhEpex0EndUCbwDGmZsJPGd8qXx1TN+bvriRzzq6/ZO
	 7w/w5ZG7/t90e7jjUw2I/DfomnpGZ7DrB+Y/GSvoCIvtNYhaGGD9t9kO1QkkWdlyh4SHg
	 SILEU1HLr2vSHfbOXDm2lcLjIUrOeSP3wVEshbbqM1V2Rg2llmK5LQM+R2h7xhv00mTr0
	 wmoCYiB9an39RntuK1O7QZOCUNIMTRFkIrxxLhDFnmmasXqxuved6mhZALlrddN5UDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8irWX3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5619B606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8irWX3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FCC91F000D9;
	Fri, 18 Dec 2026 17:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615340;
	bh=kGUVDvGI+2+S2bx3gvyX3LIfq6xhaHiZZmjKN7g3Ndg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K8irWX3nv/jRXrrHERS3L83u1cQe+ozuDKb7MnDB830blEReTAF4M6AaUZPQ5SK2Q
	 +qr1UPtp40hIhGvnlVVzlFjxvbHVRDHB3hq6dw4VLfWcwzMvauDjbY3COjYUkf0rpL
	 XFrSk3gcO1R9Gj3qa41ZAvuRPRycEIY7a+P6PLjHKhcS1DHfDxQ7OpSi4dQ2OSY6SR
	 PxPRQ93WPtbaJOwQMVq8yUWeCPgV9o3X6mG4iKM8i+Qels0JUUOTqLlQMXVSNro2xu
	 gUl1PJqhG1o/oEMY+PG0GqqrNTt+FzSD4S1sU4n00ojGUqQDFFoT5Yy+JeH/vXj/Uv
	 LXh9GuB0l+DOg==
Date: Fri, 18 Dec 2026 09:35:39 -0800
From: Kees Cook <kees@kernel.org>
To: Aaron Ma <aaron.ma@canonical.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Henry Tieman <henry.w.tieman@intel.com>,
	Qi Zhang <qi.z.zhang@intel.com>,
	Beilei Xing <beilei.xing@intel.com>,
	Yahui Cao <yahui.cao@intel.com>, Jeff Guo <jia.guo@intel.com>,
	Simei Su <simei.su@intel.com>, intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v4 2/2] ice: clear Flow Director entries before reset
 cleanup
Message-ID: <1797612760.65f0aa3d6feae6d4@kernel.org>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
 <20261208080908.109246-2-aaron.ma@canonical.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208080908.109246-2-aaron.ma@canonical.com>

On Tue, Dec 08, 2026 at 04:09:08PM +0800, Aaron Ma wrote:
> VF Flow Director profiles are never replayed across reset, so any reset
> with VF Flow Director rules installed also dereferences freed entries in
> ice_reset_all_vfs() -> ice_vf_fdir_exit() after ice_clear_hw_tbls().

Yup, an LLM found this for me, too, and then tested your series under
QEMU, with an emulated E810 and not on hardware. On mainline, a VF with
one rule and a reset of the PF are enough:

  BUG: KASAN: slab-use-after-free in ice_flow_rem_entry+0x18e/0x260 [ice]
  Workqueue: ice ice_service_task [ice]
   ice_vc_fdir_rem_prof+0x2aa/0x630 [ice]
   ice_vf_fdir_exit+0x1be/0x510 [ice]
   ice_reset_all_vfs+0x3de/0x870 [ice]

With your two patches, that's gone. So are the use-after-free when the
driver is unloaded after a failed rebuild, and the crash when a profile
can't be added again.

> +			if (err) {
> +				dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
> +					flow);
> +				return err;
> +			}

Could this skip the profile, as in v3? When the firmware has none left,
the whole rebuild fails here, and "ip link set" then only says "No such
device". With "continue" here and below, the port stayed usable in the
test, and the next reset brought the profiles back. Sashiko was right
about v3 that a filter added before then doesn't get its profile, but
that's still better than a port that needs a driver reload.

-Kees

-- 
Kees Cook
