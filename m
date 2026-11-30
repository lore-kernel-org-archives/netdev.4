Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007605;
	b=SRcEQMY+o7ie8nP8zRAphxqYTlvPDwjdAjtngwZchecKRARrqfYfPyw5BV10DHtKiETh
	 /kbszj6UP9bGsUC89hSsTrPyxkMPla+DIV//J/bmgystetcMu1XJuv44URqa83YIomFmy
	 xZsu/HRKLuZt1jzGeksOKmfosTzMEmaVysPHg5TvljYQaE8amwIFsbrrHP+bO1FpVHQ6C
	 iKrEQYRX3T4cJeHWnCnyoyTt9Cu1T+TByYPLtUt0vtxW0imkVkjf606LCo+/cYjZPmxCF
	 /IGx/7gCPH2c67TyHsqOaDkw+fjl+HPWekvuHtx3HJsKx0qX6ILpmwIS3Af0OT3eXFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=r9kWTccyBun6taH7tpdMp1NtP98rcDtQ4eTxhYwC1Ms=;
	b=qTEV4232SmofH10LeBDL2NWHoyagjJTptd3iPXiV9oaaPKdqv2O7UUWmKI+iFs+C8bmf
	 n6OR8lZMe6HMNQMK+uJRCoXqDdQh4sBLqLwCIsCE6xJ7GhgOTrhWRXbk9sx+8i2avr9O1
	 APwn5WdQTL06Hd0t2txP1nF3/EDpRJLloHQdRSpWGjDJUtM9AhIX7ZrLdaSCNbCwst4Ha
	 iC5xyeQlpOOKbRHGv5j01cM0ItJqa3RXqskH+5eTODgwmsLjjTQJkaf3kaCEDPV4XqGs3
	 1B01vwmx85Rd4jDhDqLQdRcwtQ73BOXnsf68+GpoE1tRmbj+v4vW5Q6rDuX7Nr7nKKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICmLbfML;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6236606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6236606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICmLbfML
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so12636975eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007604; x=1796612404; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9kWTccyBun6taH7tpdMp1NtP98rcDtQ4eTxhYwC1Ms=;
        b=ICmLbfMLSmibmE0+NIQ4EiCa0i8tlkdveYO5Orro5RHdy1Mn90+njcQjShmd71iWJw
         oLCgfQPGtgdLrG9r/JI/sHmi2TCktUj00lf9pbihhXm/6WwWl6uJVkwrgBIeXr8Y1CJ/
         gn6hIr0bbwceYfxipNIwXUvy6/fjqmY2mjSw03OBHoA9BEfGTsr+D68fcFkZu7Wdf2Oe
         GKDUmPnPNOBoIPYEAAeSMUBNVRdXIGDWFSqp7z9TtN28xJ/pWhPZuzlUD86MszpdcO8w
         wWxCFlgJpIvfJl+OM7VaY94JVIQKwT2YcoI1ZZdUkTB1fS0CPujfLWBdLt32ydoqy7lJ
         r6rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007604; x=1796612404;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9kWTccyBun6taH7tpdMp1NtP98rcDtQ4eTxhYwC1Ms=;
        b=uv28fu76OI3YNYW8NisZ/JpPxsEOch2UnrKItDUKurRjTjVoMw/6YCYXzHeDqGPTz5
         BqIYgFVreWAU7KV70+fvUxz0CVNHrXYbq1eIp/5WtKriAp/iz/Izb4KyXvqyrroPfbGF
         PDDgp+BmtQuBnnufIQx5Pbz8NAoaANGQkREp4s9l8MErSHk4u3WzT8LnlCIZyvuel+ca
         82NoARWXGqJEVOczoji7dNX0+lDO7MAjkYvI5GDVMeupZdrq0NIeox1nSOd0KM66rXda
         1dZwt87ThBbIyRLY8v+42xPrTrMDRXi9q4qXGiU6+PEMmXllcvAhzrCA1yOveUc9fso/
         j8WQ==
X-Forwarded-Encrypted: i=1; AL+hErFIOwnNdq7J7lt/k/DPTenobbE+/4kk30/14tJCMihKHeEONq39NoXrJKhXQPkqN51xJ1Yk6kM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fik43BzQR0Qy95ujOsed1I45wIFiXPDCa69TIHm0ONJfN8KzE
	SUyXMV2WzVMUTV9ZZ88izGos6pkMYZqDAINM+zQV1/c/6DQStX2aqlbV
X-Gm-Gg: AZFdTZedi3yeCiqP8suzC1rtYImvWWjoD2E5MzxMZTW2VliQ4mSkxshHFl7Nm6JZVQs
	uG8ItecRCl3eIqmR8mSdQL6KJ4mjuN/QXa3b8HKoAmsw4cxdLSJYPar+BnyUq5tAcE5vlNuJ+oq
	oeRoT8dFZxreDPxqY5dyuuB4boLcvYJOWqF/kb0FM8vsd/gtt6urp+6ts/oVybyRH04L5xw+wgJ
	6f2+I5R1iNXU8SfmYY12OqOPpGh3nqByGmk7LbmDZ87owyswPa2J7pxsfTV5ckEe5GY2o3pEOMz
	Uk0W0Y+PMQ5rppPoU+kQ2Tlz3ED3Tdr0Hf9b4D7To4dADGR1pHC8ZNJP/w5vQzGf0GAdgEn08hU
	Xml5LnsQbv0ynn9Sv9GIf+W0SCti/3i8mxqjg1cOBBj6wFKazqsXz6qM9tgU34PaKmIDIqmpL2e
	8NC3MTKfWL0RIZvYcmf/ML38/UwD37sjQgv/WPPaxooMLWwe8hmlfMP+cHjTFvxO0pi8jxJtzXf
	dIXZ1da+abr3KV7he7iN2AyvIlR6+VyRtB3KHVxdPgLrsxdQ+RGwnZZHM8Q2fAsYMx4wc1fUK6W
	m/zenp9UzolU8MGLKMcQdzWbFciLEn56ob/8mg==
X-Received: by 2002:a05:693c:80c2:b0:35d:4185:5395 with SMTP id 5a478bee46e88-3856eb492ccmr34035023eec.16.1796007603763;
        Sun, 29 Nov 2026 19:00:03 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:8026:213e:92df:cd73:a4a4:dc5a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm89480400eec.13.2026.11.29.18.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:00:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] net/mlx4: fix error propagation in mlx4_load_one()
From: mdshahid03@gmail.com
To: Tariq Toukan <tariqt@nvidia.com>
Cc: netdev-bot+sashiko@kernel.org, mdshahid03@gmail.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
 linux-rdma@vger.kernel.org
In-Reply-To: <6a2e2a9d-090e-4bd4-ad13-be5dbb595cca@nvidia.com>
References: <20261125022913.205366-1-mdshahid03@gmail.com>
 <179591990200.3146.7754207940035693581@kernel.org>
 <6a2e2a9d-090e-4bd4-ad13-be5dbb595cca@nvidia.com>
Date: Mon, 30 Nov 2026 08:29:46 +0530
Message-Id: <179600758610.13737.12438018476210688114.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi Tariq,

Thanks for the review.

I have addressed the error propogation issue and the private error
value in v2.

I will address the SR-IOV validation issue in a seprate patch,as
suggested.

pw-bot: cr

On 2026-11-29 11:16 +0200, Tariq Toukan wrote:
> 
> 
> On 29/11/2026 4:38, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issue(s) to consider.
> > 
> > Critical: 0 · High: 1 · Medium: 0 · Low: 2
> > 
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchwork
> > know by including "pw-bot: cr" as a separate line at the end of your reply
> > (one such reply per series is enough).
> > 
> > - [High] The fix leaves the same bug in place a few lines further down
> >    the same block of mlx4_load_one()…
> > - [Low] The commit fixes a real, user-triggerable bug, but the message
> >    does not describe its impact and has no Fixes: tag.
> > - [Low] mlx4_load_one() now passes on the raw return value of
> >    mlx4_check_dev_cap(), which is the private enum sentinel…
> > 
> > --
> > 
> > net/mlx4: fix error propagation in mlx4_load_one()
> > 
> > This patch assigns the return value of mlx4_check_dev_cap() to err at both
> > call sites in mlx4_load_one(). Before this, the goto err_fw paths could
> > return 0 left over from the previous successful command.
> > 
> >> If the helper return an error ,execution jumps to err_fw,but err may
> >> still contain zero from the previous successful operation.
> > 
> > [Severity: Low]
> > Could the commit message describe the user-visible impact, and could it
> > carry a Fixes: tag?
> > 
> > Before this patch, the failure happens when the num_vfs module parameter
> > requests 64 or more VFs in total on firmware without
> > MLX4_DEV_CAP_FLAG2_80_VFS (for example CX2). mlx4_check_dev_cap() fails
> > while err is still 0 from mlx4_QUERY_DEV_CAP().
> > 
> > mlx4_load_one() then runs the full err_fw unwind and returns 0, and
> > __mlx4_init_one() and mlx4_restart_one_up() treat the device as loaded.
> > 
> > The unchecked call appears to come from:
> > 
> > Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
> > 
> 
> Please address.
> 
> >> diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
> >> index 036135df23bf1..9d89721077c94 100644
> >> --- a/drivers/net/ethernet/mellanox/mlx4/main.c
> >> +++ b/drivers/net/ethernet/mellanox/mlx4/main.c
> >> @@ -3505,7 +3505,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
> >>   				goto err_fw;
> >>   			}
> >>   
> >> -			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
> >> +			err = mlx4_check_dev_cap(dev, dev_cap, nvfs);
> >> +			if (err)
> >>   				goto err_fw;
> > 
> > [Severity: Low]
> > Which value gets propagated here? mlx4_check_dev_cap() returns a private
> > enum sentinel, not an errno:
> > 
> > enum {
> > 	MLX4_DEV_CAP_CHECK_NUM_VFS_ABOVE_64 = -1,
> > };
> > 
> > With this change mlx4_load_one() returns -1. __mlx4_init_one() passes that
> > to the PCI core as the probe result, and mlx4_restart_one_up() returns it
> > up the devlink reload path. Both will report -EPERM ("Operation not
> > permitted") for what is really an invalid VF configuration. The same
> > applies to the second call site in the legacy-mode branch.
> > 
> > Other configuration errors in mlx4_load_one() use -EINVAL, such as the
> > "Trying to configure VFs on port 2" check.
> > 
> > Would it be better for mlx4_check_dev_cap() to return -EINVAL, or for the
> > call sites to set err = -EINVAL?
> > 
> 
> Please address.
> 
> >>   
> >>   			if (!(dev_cap->flags2 & MLX4_DEV_CAP_FLAG2_SYS_EQS)) {
> > 
> > [Severity: High]
> > Is the same problem still present a few lines further down in this block?
> > Once mlx4_check_dev_cap() succeeds, err is 0. The invalid SRIOV state
> > check then jumps to err_sriov without setting err:
> > 
> > drivers/net/ethernet/mellanox/mlx4/main.c:mlx4_load_one() {
> >      ...
> > 				dev->flags = dev_flags;
> > 				if (!SRIOV_VALID_STATE(dev->flags)) {
> > 					mlx4_err(dev, "Invalid SRIOV state\n");
> > 					goto err_sriov;
> > 				}
> >      ...
> > }
> > 
> > This state looks reachable. mlx4_enable_sriov() starts from
> > dev_flags = dev->flags. If kzalloc_objs() for dev->dev_vfs fails, it
> > exits through:
> > 
> > disable_sriov:
> > 	atomic_dec(&pf_loading);
> > free_mem:
> > 	dev->persist->num_vfs = 0;
> > 	kfree(dev->dev_vfs);
> > 	dev->dev_vfs = NULL;
> > 	return dev_flags & ~MLX4_FLAG_MASTER;
> > 
> > Suppose dev->flags already had MLX4_FLAG_SRIOV (existing_vfs != 0, or the
> > reset_flow path). Then this returns SRIOV set and MASTER cleared, so
> > SRIOV_VALID_STATE() is false.
> > 
> > The err_sriov unwind then tears everything down, including
> > mlx4_adev_cleanup(), and mlx4_load_one() returns 0. __mlx4_init_one()
> > takes its success path:
> > 
> > 	err = mlx4_load_one(pdev, pci_dev_data, total_vfs, nvfs, priv, 0);
> > 	if (err)
> > 		goto err_catas;
> > 
> > 	return 0;
> > 
> > On the reload path, mlx4_restart_one_up() would also continue into
> > restore_current_port_types() on the torn-down device.
> > 
> > priv->removed stays 0. Can a later mlx4_unload_one() then run the teardown
> > a second time, including a second kfree(priv->adev) and ida_free() in
> > mlx4_adev_cleanup()?
> > 
> > The matching check in the SYS_EQS path already sets err:
> > 
> > 		if (!SRIOV_VALID_STATE(dev->flags)) {
> > 			mlx4_err(dev, "Invalid SRIOV state\n");
> > 			err = -EINVAL;
> > 			goto err_close;
> > 		}
> > 
> > Should the non-SYS_EQS check also set err = -EINVAL before the
> > goto err_sriov?
> > 
> > [ ... ]
> > 
> 
> It can be a separate patch, as it has a different Fixes tag:
> 
> Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of 
> EQs and MSI-X vectors for PF/VFs")
> 
> Please target net branch in your V2.
> 
> 
> 


