Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509627;
	b=KEOjfDQQCtFjN59znz6w7NTNGjL2ncCNHXGRLfUflS0ZkMfpbLftrkwqStboYVX2ZmUB
	 CJJ5lLLYJLiAc2ajTKC/aubcmlgL5L8LPWB/tmv94k0hyjiokTmAxYuhNKRa2JD0M5728
	 EOdlk8VkTOhmMbt/a7vIFlGGLThVahZ05dx3j7n5LvTcwi/J56gGt06OyD7ViotQ9nqLn
	 vvl3e0m2YVgt8HW8oOJMBsOLfqDd1VfK1lPAU9RvDJn4R1OpBWwidkrhUQtLfiOOdpqDm
	 Dxw5CeBCdQ42bdtAeEQmrnURlVYJ7Ozaq4mBm3jOmXPYJUAcswKXkB/Y8tAg4JNVPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509627;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hGjxmHwsOd7AQ4HdUp05TDtroqh6E9X3IuvIWOljpwM=;
	b=1lB1FAjvtOgco+xaVAvdthYIZQLyCZqw9w4Bc37gKSqJd9OYpVIilh47spTpcn/FYjVa
	 hUehdF35TcNrf5RWL/3PNQqwpn4Cumdb2pAqEdwXNYRo+zkkj2QfbFImjKNqrE1972dld
	 U9I2NV+EM8Wxs+itAnEF8qmwswqIBSCH/CgZqxX19ElOgQz4NJ0cM+QR1NRCgE+Dv2drV
	 2PRJdxv3+3C4sMnXqKmAyg6F/0TjxvibxX65kKp9zCybwzzVA4RyjqRePfqPx6B1Q1+Di
	 HlxKHUnZzFD0omtUVz6XJqQyHWXGC5ElLGLYqUudvEhdzpoE7X/GpU7tsVDkEcO74Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SydZ3Dcc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB58606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SydZ3Dcc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3676D1F01564;
	Thu, 17 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509627;
	bh=hGjxmHwsOd7AQ4HdUp05TDtroqh6E9X3IuvIWOljpwM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SydZ3DcczRG2YLpGMrlkG/hacwMCi3y2XGY9GJ8LKSnv9Zcw6kWeJIcvzi0IcGZ1R
	 5UuJLV0koKB8aBkhlY6zxO/3PIt6kg6FegOkgQc0QcOFKD/6SLSLhVEGbNM1ugeos+
	 rMO8W0CmK3FV+8CydeEJmM8qH3jq7rTk6TQA27YXTaXoaLiNwNWLRtS07ufnpqRL1I
	 b79whdnNi+F8pfRFp4gp93SYyA6YmfPq5BXoxeSuuIhIRL3+QLYE+A96AqVwKckpFh
	 ZwQBZsK7lTrPmM2uRzSpEL5VCXzTuyeAW6A1h08Tig0smDtTPFF3WrOWiC8sXGQ+hv
	 3hT1iT4LkuCZw==
Date: Thu, 17 Dec 2026 12:13:42 +0000
From: Simon Horman <horms@kernel.org>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	George Cherian <george.cherian@marvell.com>,
	Jerin Jacob <jerinj@marvell.com>, netdev@vger.kernel.org
Subject: Re: [PATCH] octeontx2-af: Fix leaks on partial NIX health reporter
 setup
Message-ID: <20261217121342.GT192805@horms.kernel.org>
References: <20261211091501.3476554-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261211091501.3476554-1-202635561@mail.sdu.edu.cn>

On Fri, Dec 11, 2026 at 05:15:01PM +0800, Guanxin Li wrote:
> The NIX teardown path returns early if the RAS reporter is NULL. If
> event context allocation or creation of an earlier reporter fails,
> this leaks the container, any allocated event context, and any
> reporters already created.
> 
> Only return early when the container is missing. Run IRQ teardown
> and drain work when the last reporter and the workqueue are valid.
> On earlier failures, let the existing per-reporter checks and frees
> unwind the resources acquired so far.
> 
> IMMI reported the leak, and code inspection confirmed the error path.
> Runtime reproduction and hardware testing are still pending.
> 
> Fixes: 5ed66306eab6 ("octeontx2-af: Add devlink health reporters for NIX")
> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>

Hi Guanxin,

I would like to suggest that this is more appropriate for net-next than net.
While it is a bug fix it does seem to address a long standing, low severity
bug that has a tight blast radius.

In short, I'm not sure it's bothering anyone. And if it is, not
sufficiently to be considered critical.

> ---
>  .../marvell/octeontx2/af/rvu_devlink.c        | 20 +++++++++++--------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> index 0268cfa443ff..de69e5ce95a8 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> @@ -581,14 +581,18 @@ static void rvu_nix_health_reporters_destroy(struct rvu_devlink *rvu_dl)
>  
>  	nix_reporters = rvu_dl->rvu_nix_health_reporter;
>  
> -	if (!nix_reporters || !nix_reporters->rvu_hw_nix_ras_reporter)
> +	if (!nix_reporters)
>  		return;
>  
> -	rvu_nix_unregister_interrupts(rvu);
> -	cancel_work_sync(&nix_reporters->intr_work);
> -	cancel_work_sync(&nix_reporters->gen_work);
> -	cancel_work_sync(&nix_reporters->err_work);
> -	cancel_work_sync(&nix_reporters->ras_work);
> +	/* NIX IRQ setup follows reporter and workqueue setup. */
> +	if (!IS_ERR_OR_NULL(nix_reporters->rvu_hw_nix_ras_reporter) &&
> +		rvu_dl->devlink_wq) {

nit: The correct indentation is like this.

	if (!IS_ERR_OR_NULL(nix_reporters->rvu_hw_nix_ras_reporter) &&
	    rvu_dl->devlink_wq) {

> +		rvu_nix_unregister_interrupts(rvu);
> +		cancel_work_sync(&nix_reporters->intr_work);
> +		cancel_work_sync(&nix_reporters->gen_work);
> +		cancel_work_sync(&nix_reporters->err_work);
> +		cancel_work_sync(&nix_reporters->ras_work);
> +	}
>  
>  	if (!IS_ERR_OR_NULL(nix_reporters->rvu_hw_nix_intr_reporter))
>  		devlink_health_reporter_destroy(nix_reporters->rvu_hw_nix_intr_reporter);

The above notwithstanding, this looks good to me:

Reviewed-by: Simon Horman <horms@kernel.org>
