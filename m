Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284685;
	b=VVd2RaJw4Jw42SPmI49RuUS7aXkc6luOWi/6XzqM+YEwqZoP8MqFX2LhduIMYfhYa/LB
	 eNqVkc1VS7bvJlDYt0XYgaeJmTt6oVinDvYK0CX43AETFX6fC5pfK7PInh4tmDccZrM5E
	 P4V2J2LO5V7OOL54neZYY7AjAUDG/puU21f2etog5Knc+yF3vEA24kaUoKCOM+MTJBY2/
	 ZbTEEOjw9M3bSprE8xgv2PJJTodIfdkELnk8LhGqU9V3Mh9xTmgGH3y3Sn6G/YK8ugVoV
	 2ltAx4TTmdunbYy8tNRQ5/wGUDqWJe4PLedTn29dZRhurVj0oOGK76Pk8Ke50brK/5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284685;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=AGu1Ut85C26T2qZuIoJfXRsGPIgxz9CC8Eelnx/OwFAnGsyBayZaIKW4f6c20BHvq7VS
	 zeMB4XvE7x4NlR9myRG1+7hU1imNcWkhlqIUAvj7yf2iO5lfUOFeS9IgrEhKD110SEE6j
	 9SC4pnhKT05Dlk6w+uSARGDzUJnxToSRne/ivIDws25Qa4gt2pM/TjeEph3MVdJRZ0uHt
	 a1Vn8C3+tF/abDgxUFlXvx5RNCTGldOBZNc9aku5rQ/r/ARjnyfPxbSkv6F87uPyPasEd
	 4LWG1RCtF8vfz5+ve4AThB1ETjNr3CvANT+C6hD/yxsXtd87oEiksKWSMD6Elj7Py3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=RnmADuIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.165
Received: from mail-200165.simplelogin.co (mail-200165.simplelogin.co [176.119.200.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7600C606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7600C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=RnmADuIg
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796284682;
	cv=none; b=qhLymYb0mkWyenrsJX8OS92mkMsu+I1AWVNWgOSCj4k3IcuZd4PS6zb0PlahbkbhWmH40q+Ex4qBwLhNJXCwOIKYx042yacyR5vK9NXipa4j+aWDfyiNCkQ7JNkIbMZjtNWBRET6SUEKun4Nbl4wwvJzpUtinrNrPj6hJ6ajDFJSWPCfyzgfsbc7GzhLuZbAGAtV28pH7W5qfyoD2wQyrIwv8PC9EDvv5UbhJafk8ILeqhJ/sdtR5Po/ZCu9RJaw1I1Q7RMep1iwc6TyoLmLHrrMz8QxI3QUdjuojp1nSGB4Lmg8F097+Jnjq3OS8P71iqC1Z96PXjvZ2n3D4YkS3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796284682; c=relaxed/simple;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=Pd9+sCRey6LOyUrSnP5z9K9HzeFseRn8ffDggGPqtLPxAwT//CgBz64oiFm6poWtJtAlZRnk9OA+btOVY5PuNYcaQcKYGSk6pIJFmTi3OcGd8j9vJb/aBTdRMfaEZkkcUq9nMDN0LcQxQFIXK8wSqdPFJKdR9TgMIm2HKgeAK4SaNZZo1GNtJwrM8xhuYIZcqwD/4KrwhbvSVX+D2MNrVNlhkVHcvgPghqo0klcQ9iUbFqZIhY6wmdVs3SsdvROQg4yyJD+pO3jUaccIC0gODjy2FvmuDFu8nhBhOeY6CYXINMS9kyxOur4Y6KiIy+cy2bv4P9/E3JZAF/5v7Vsu/w==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796284682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=RnmADuIgaclD4VZ1X4VyplwwnhhkMJuhCzENupdV2o4fl5BXjqCz2LJE04orILzSlTX5iP
	aZI7e4zvQqx5LIQE2X00ZcyXVlmS61UKU635yDQXSzF+YrZMxhbD+mlsO0YHe4URZiXC9Z
	S6aKH6FFnVRIk69Lu9X+hSgW2TUmKi0=
Date: Thu, 03 Dec 2026 07:57:55 +0000
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
In-Reply-To: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,"David S. Miller"
 <davem@davemloft.net>,Eric Dumazet <edumazet@kernel.org>,Jakub Kicinski
 <kuba@kernel.org>,Paolo Abeni <pabeni@redhat.com>,Willem de Bruijn
 <willemb@google.com>,Simon Horman <horms@kernel.org>,"Michael S. Tsirkin"
 <mst@redhat.com>,Alexei Starovoitov <ast@kernel.org>,Michal Luczaj
 <mhal@rbox.co>,linux-kernel@vger.kernel.org,virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org,Sashiko
 <sashiko-bot@kernel.org>,stable@vger.kernel.org
Message-ID: <179628468236.8.3720263822159590406.1829255724@eldare.de>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
 <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1829255741
X-SimpleLogin-Want-Signing: yes

On Wed, Dec 02, 2026 at 10:15:32AM +0100, Stefano Garzarella wrote:
> IMO this can go after ---
>
> Anyway, if you are happy with that and net maintainers like it, I'm fine.

Thanks for the review. I am fine either way: I can send a v2 with the
discovery sentences below the ---, or they can be moved there when
applying, whatever the net maintainers prefer.

Jerome

