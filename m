Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938335;
	b=sazi8D0iZi+cdNvOKXuXYUzjKsMR5g9S8/oIm1rKBcF8h7AHXFp3n21NzouMOqolp+ip
	 xLY5ftVDLnYXIQebSq0gm3IQ7tMq7mHsCkgGtoBSEh5DajH7IM8dhZ94j0w7X/k+cT/Gr
	 OuLcaNiO8KwPH8uR9/I02qnpT6elS3+HO0USkgzWZErZPt/PYcn2aEwKfdYIERUSVWb/S
	 LkJdIMIJFtYtLgDrfJR/z5kEjZSJsKd1xj2joj/ssr246jbACG+kMLGQaL5TmdNiAzV67
	 M2ZSPZ1mfQkM85Xdoq98LqN3Tczx6FyoNKo0nYg1Al2esuP3j2Y78CVzrYNgA08P/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
	b=X8jU4OwajAYAYuWhjjes4DEYCfbnjoslZSCfo9sMR4q9rwGK0iZ6HP1kT/o2sp1uVoF5
	 bv4Gs8qDGVL3TIH7UjO6Qsf1sD3bI0x9x7b8W+AB875ZzSuuoYn8APomauI4+ebnScw1R
	 eyP71MvcVgf0COof/5g//SqAjRCM8vr4ySd/cxw5liAeM4SjIJse2XYN3uusXhei0auX6
	 kt116CX3DDYFgXGoWb8LxJrD6xyvH0nlmcq5ZbiHLU1tH5d8MEkEIjhGsqns17Zcf6zmy
	 g3RL6BfC8BeBoJ5aJts5wbNSnbK1Q75YYeLNhXu9nbrZo+i5a2KEW93dM4bPPeLvUmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNpMfJFE;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D664606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D664606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNpMfJFE
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02f04a426so1400745ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938334; x=1797543134; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=GNpMfJFExkIo+A54JwUzMXMjihN0fjopqRsy0VfC9/5AoC+pn8glX//h4J83YzTo4y
         VP2FtcGEYpeL3JYBEPGoZosZVGVVyxPZrOaMVY63u5/aaTKInATS94zXbJwXDgdxia/A
         YWvrN0Vs7VKO9NMvPfkaqToqQf/wTcFGObJ7DkWg5IwJ9UaLF9QFMMiQUU179ASMiGzR
         6rE9eHL3MUhimSmJpiaXNwIWskJKbxX7JucTxTR48sYwHSg97jcSyRiAGYKJ1cEHuxTx
         ws5hQpITMs8D6iVvkdIl9P1NvTyF4+ZHfroVtKNqmFx8FxX0wWw3R9vtiWKHKnZH2NdL
         6APw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938334; x=1797543134;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=Co/EUbnyQS74oFLOPLCRASdO4rHqV1pXaa9i2R+sfxuT3AJ35sMynmoNA+Y/TYk2ML
         7tQQMdSNjx6s2l+UjYJfTbIkfsCoOkC7bYPoA6vRiLlyqDvDv7Y5fSp4H6mrJrrCYOT+
         Ufmrv4m1kbSHy5k/1xsRj1r18Gn1XIgA5r2LlW7JxERYps8oQqPgxqkRx15J+2Hl9Rq3
         4I6cXXL6s/2aTQaGZOSQUmufpwWCc//hfTvv7nC2GwTwJzNeTKhHIsT3DPLhr9lY8eti
         ZoGiG4u6QY6yEVx4EG1bXdZi8c6/zUgUvl15DShsJd5456fEQt5+j2sUvD0FAnliiRV5
         qzvw==
X-Forwarded-Encrypted: i=1; AL+hErHWofHtn2AN/ufHzjVJrt8aD/rC7Nz+yGlIDgBqVDpRtpq8iWe7ec2V/87eyw7PrWmjQtKkEpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyEaPrZe8e2y1wmdouC9jGlHjyapVgMJGMdhMfMcCrFEmq3+32
	VWyP/yHdUuk/pisM2NE61fSQE8pWKdPE6R4DwQeAHGOCf4deqVeTj7rl
X-Gm-Gg: AZFdTZdYviklI0blMuIjDaZRn191kr4fgJ8A4QG1Hi4UmFD968j43xs1wjCRBfyqYeU
	v60Dm4j47uV7F0kyqhE/Gz0EqM3Yb20vqL4JWjndhhjwrgAO3gefb7okeLCTnzK16ErXdtY/Urk
	/VAUakKDywkA3Tv4TkUmT6Kb9eOOUooZ2OHxiXuhdePPgovGgjCmWARZXu46Y04d87dwVoFOGp6
	4kkQSQeRZp/6NstL2FtIT1Vsb/dwyDr2j6CgLIXd6XM5rwVxzL5+yQzDqpv8mHxNEB08qI8Gfb1
	qIB3D/5nBByxXCijccCTue3KofWkvY7s6fyXVMMa7uxegAnqKkHw2WMNaY1SqETpqTyvh0eqAvN
	EoCsRVr5n7WswuTChMaJ3B69HcgL5UbmgYYGa+njXWNQyZJQ73EBig3qGtN99DqtbjknFRcoq/I
	pmZ/DPZbOngaSub7DBPBwn7wh9XQ1clV9LB8xAg6vabt2r6Jf8AD6egHfblFxmqvamKAU5R2Peh
	mdMml9kN8sd7/RAycKrcM/XMktovkBiKy1z4CIdqwh8I1uCLOK9NJ9f60F5N2ZaRCTR+Kdb6Jhs
	lPIEaKChhw9RVX/0Be7w4Gtu
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr6009735ad.58.1796938333851;
        Thu, 10 Dec 2026 13:32:13 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a19b0sm1606725ad.42.2026.12.10.13.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:32:12 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:11 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, kvm@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 2/3] vsock: factor out connected socket
 matching
Message-ID: <axsaW/AI7l7o0TU2@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-3-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-3-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:48PM +0000, Jia Jia wrote:
> Extract the connected socket lookup predicate into vsock_connected_match()
> so the virtio RX batching path can reuse the same matching rules.
> 
> Keep the peer address, local port and network namespace checks unchanged.
> 
> Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> ---
>  include/net/af_vsock.h   | 10 ++++++++++
>  net/vmw_vsock/af_vsock.c |  9 ++-------
>  2 files changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
> index 5549298c1ec6b..e2fe5c0390dae 100644
> --- a/include/net/af_vsock.h
> +++ b/include/net/af_vsock.h
> @@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
>  	 */
>  	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
>  }
> +
> +static inline bool vsock_connected_match(struct vsock_sock *vsk,
> +					 const struct sockaddr_vm *src,
> +					 const struct sockaddr_vm *dst,
> +					 struct net *net)
> +{
> +	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> +	       dst->svm_port == vsk->local_addr.svm_port &&
> +	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
> +}
>  #endif /* __AF_VSOCK_H__ */
> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 44cee74519555..52640f7e15565 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
>  
>  	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
>  			    connected_table) {
> -		struct sock *sk = sk_vsock(vsk);
> -
> -		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> -		    dst->svm_port == vsk->local_addr.svm_port &&
> -		    vsock_net_check_mode(sock_net(sk), net)) {
> -			return sk;
> -		}
> +		if (vsock_connected_match(vsk, src, dst, net))
> +			return sk_vsock(vsk);
>  	}
>  
>  	return NULL;
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
