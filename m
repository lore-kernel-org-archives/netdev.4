Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129598;
	b=ea+kjso6hQE/XQ1+pPd1SY3bD4Xmwmee0N4FJ64zZkMiUlRbap3s6sX6eIHKjKh93sF+
	 3+Wlgcl+232xyyby0KXygqP5G/KAAGYtXAR5F20D5lXOK7JO1e9r/SZ4fcV0q9tMarUWl
	 +QeeD96V6iSkRBYD+jP23R2OLL05XHo0dgr7diNzESDsjPa0LTL00T00O9+zHfK7gW1gt
	 Ao9HmFOQml2G7Z2pIIsgG86PvipSJez9m8LNQ3F/wzG2Eapgnn16a+4E3TbatlBaAyGuz
	 FyaQ0mrNtY/yAJ6FjFzwEZ3Ke1lws1NJzWUb36uwUKcPb1QTTy42Cro2WCNHVgfUHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129598;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mCkOrJH10HRWOzEUbu2v+sRk8pVhW0Iy8GlVdAp80cU=;
	b=MXne3TBAHdsW6UEVK90rCfnkceYaFnnqigItTDSn7KUPuaF+Ix2vEggyYJVt0hDle5os
	 Gy1hg81ZUVOVHeBVhylyl3e2y6bra7JPR1kLSEX/ytApwC5GSgBm3Ak47JQwcrdNEPrnl
	 UvVNkhfiJS8Qe2C40pghJPjr0/5o16VkjhCZNZnLe1QyDup27ScTWJaevyuFCZ2iEXxvU
	 dyiiKYdh/rkjYS0/LkNo5DaN0lf5zSorku7VqJ5xWQocYklEvXTlaxTCMMFvREau8Y7eA
	 Bj0MYjNYMGsSiBBBrJdun+HzNgsFD3eNhaEngULPhx/oTUPlDae0loIkRG5YAE6nrog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCEB606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCEB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from localhost ([10.193.191.22])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6B1CrDJG026723;
	Tue, 1 Dec 2026 04:53:13 -0800
Date: Tue, 1 Dec 2026 18:22:45 +0530
From: Potnuri Bharat Teja <bharat@chelsio.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [PATCH] cxgb4: use kstrtou16_from_user() in tp_la_write()
Message-ID: <aw7DHYjaU3ntb8lU@chelsio.com>
References: <20261120104907.831328-1-dmantipov@yandex.ru>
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
In-Reply-To: <20261120104907.831328-1-dmantipov@yandex.ru>

On Friday, November 11/20/26, 2026 at 13:49:07 +0300, Dmitry Antipov wrote:
> Simplify tp_la_write() by using kstrtou16_from_user().
> 
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
> ---
Hi Dmitry,

This looks like a resend of your 14 Aug posting, which Jakub marked as changes requested. 
The code is fine according to me, but the commit message still doesn't cover what that review 
asked for:

- kstrtou16_from_user() reads at most 18 bytes (the old code read 31), so longer input is silently truncated
- values above 0xffff now fail with -ERANGE instead of -EINVAL

Please send it as [PATCH net-next v2] with both points in the commit message and a changelog that links the v1 thread.

Thanks,
Bharat
>  drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c | 13 +++----------
>  1 file changed, 3 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
> index f521737d1275..ae9ab0d51e27 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
> @@ -664,20 +664,13 @@ static ssize_t tp_la_write(struct file *file, const char __user *buf,
>  			   size_t count, loff_t *pos)
>  {
>  	int err;
> -	char s[32];
> -	unsigned long val;
> -	size_t size = min(sizeof(s) - 1, count);
> +	u16 val;
>  	struct adapter *adap = file_inode(file)->i_private;
>  
> -	if (copy_from_user(s, buf, size))
> -		return -EFAULT;
> -	s[size] = '\0';
> -	err = kstrtoul(s, 0, &val);
> +	err = kstrtou16_from_user(buf, count, 0, &val);
>  	if (err)
>  		return err;
> -	if (val > 0xffff)
> -		return -EINVAL;
> -	adap->params.tp.la_mask = val << 16;
> +	adap->params.tp.la_mask = (u32)val << 16;
>  	t4_set_reg_field(adap, TP_DBG_LA_CONFIG_A, 0xffff0000U,
>  			 adap->params.tp.la_mask);
>  	return count;
> -- 
> 2.56.1
> 
