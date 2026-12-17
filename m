Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477877;
	b=SIlubGVLnXrwmnKFjlZTlVSautUp9dfbyzRTryTifxLhXe1N0YkKjLnpIhlMlbVK6tyw
	 rlGU9kd4Q6x0Yj0gHn2YfZx2elnzf6VSgDxw8m5icN7SAvu1ApnuWDqAGtYVIfZQjRhnz
	 voqyVBT612X5fkVuKHMguEfXGjIeBIvlWFPqak2F/sIQ4QMNlNXZQ/FI4t1qkWTmKPXmO
	 0SN0sQAbMNbpbu1kSIqKVf8EfzI+R10f8EAN9/ZBZiKXB811jP30W+HtaAx5mdx6SGjKM
	 jb5it65FOjRoZVpA/lDa/Uq/42pU0W7XEqVicSd9BSKZmP+hIqkn+k8JK82IMk504vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477877;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FUOAf/8x43QhMkRz4GN/imdZfKUQ0pmtz1jGLxWxnNw=;
	b=JynSR2qhGgz8rXW+W6LLtqZ9OKRU/P+OUwwl8Bxa3vtEzT+t49FApdh8apEjx3MkRva5
	 WDebTzedf/1Y7ear25kQXGO/6N6aWCEXqiyVeXDBtj17I0KVCG/xVGJRSks3VIgQ4njNk
	 FL+1Y48D/6Dh/Xr+f7ET6Y+W8zMGSuEHly2efTcNP9gA5whPS5QYd5GMxqFtzEXjw89Pj
	 yNCHLqyZH3EFdgS5GdfUkrztlck2M60UHKFK1ERkAUmqoIXokNhz7VtsQV4/bYPrtMUtR
	 +rijKp+ENl4yCEEs7lfkX6LSEqxkQdzqf9u/8GX1N67UoIXVMnqALM4PlCbmFA3pcnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cth32pJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB3E606A322
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cth32pJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C591F01564;
	Thu, 17 Dec 2026 03:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477877;
	bh=FUOAf/8x43QhMkRz4GN/imdZfKUQ0pmtz1jGLxWxnNw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cth32pJIOq/GRM+mYIl5etGkwcYI3VX6meBlpD6GdkRRdftdSnjH299B9Svb+/AAT
	 0t5S18AezPGZBZLnyAyyDzsVaedgrbUe2zbEeCWheXcxfg9S7QZM3rJdhTQ7PL3XyP
	 bytR2r8O8Gkd0LPYHWU9vczDtgRchlx8Pa3B/M12WiiJHc/Zm5d/cXqU623R4YRtsx
	 Mer/2AlIp9/tQ9zwqV0lKgSWcwOdjWL9ZNzWGit8VlF/czOSXTBoVYjSGBcJpsNhx+
	 2D3smxYOb7nMTqH6Q9RY3cb9hehiFJyHCgGvdsPLJUnY/m98AaaTSNasB0iwhssio1
	 aKuEPph496qvw==
Subject: Re: [PATCH net-next v5 04/16] tcp: move protocol agnostic TCP
 functions out of tcp_ipv4.c
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:36 +0000
Message-ID: <179747787601.3147.10331957037283861986@kernel.org>
In-Reply-To: <20261213142444.4623-5-fmancera@suse.de>
References: <20261213142444.4623-5-fmancera@suse.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] tcp: duplicate include of linux/skbuff_ref.h in net/ipv4/tcp.c

--

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -268,6 +268,8 @@
>  #include <linux/errqueue.h>
>  #include <linux/static_key.h>
>  #include <linux/btf.h>
> +#include <linux/proc_fs.h>
> +#include <linux/skbuff_ref.h>
>  
>  #include <net/icmp.h>
>  #include <net/inet_common.h>

[Severity: Low]
net/ipv4/tcp.c already includes linux/skbuff_ref.h further up, right
after linux/skbuff.h, so this second include is redundant.

The include guard makes it harmless, but it is still noise. This hunk
only needs to bring over what tcp_release_user_frags() and
tcp_destroy_sock() used from tcp_ipv4.c, and tcp.c already has that.

Could you drop this line and keep only the linux/proc_fs.h addition?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
