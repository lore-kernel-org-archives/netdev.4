Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869850;
	b=Ze796PZJB8GVVKe+kjIbB1Ud2Y4H1JLRWUwuPxiGLz3vJBjXUMtpTdyu7Vphaln4WPHd
	 sTApkfp3eDw5kgWm6I3MaLiqVWJln3Pc/kZ+RFLEprIvaIuI7prNoeN08F1wwxM8d+5ex
	 zJif2fKMPjwz7RxBKW1GaZ3eMVUrD1Mom3ns6Mksqj9MViHDUlgGfDDpwiNuIPts7hyv/
	 vitYCqq4JQgU5Iln97yGYzjmdyawcSRDAI2j/+iPFpu1p/euqUxYJwlPLoHhwTorcwk/L
	 cTy8osAHT7tZiVrsoOH4iUh+eO7WpWg5IQzZWJ+7THfQ7CrWvxyo3/wkIl5EwKKPOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869850;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=7Jtjq+9143/OWiEZHP3vmoB9alJeT+Sd0gl8IGPkFzk=;
	b=wbOlNqTbdtnimUeiuNV+j90uteKDSgclIjGwaCE/xxXakBF85cIGcEOYP9UYp3k3sejy
	 wFC7nXGl25ssfPsfefEajmvGjrxrcGeAjqb7Z/Ev/t4lDj/mYevLMdStKon4JQnwcD54t
	 KzTXJ/sE+3aSl87p8dQARNujw4yWztIxtxLRSPTcmzfW1X04Fm4IQOwwOcKKlWARc/0Xj
	 vcM9Ydk5TQdwJwPUqVEQuSbTIZTkzplluH/oVlOlcJwSnm6tUqMncoKirFuy1/EnGjkrt
	 vozmdJ4+OaPnnAdM6PI6NxpWgz2VAFIdZiJVmfctXiotkQBByDTLdZn+MRQVJH1colA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=cMYoS7W8;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45C7606A68B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45C7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=cMYoS7W8
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtNh620gnzMlc5;
	Mon, 21 Dec 2026 17:17:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797869846;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Jtjq+9143/OWiEZHP3vmoB9alJeT+Sd0gl8IGPkFzk=;
	b=cMYoS7W8T4x6no2Mp8CX0CXfH9XfAQ0YoBYq8Gl5e7UX3YkF0keHjIU7V++h6ZgfBe+DwT
	4r2amyQ5YDhJ8MY7l08egs+OrOXivDWzJOjGbd8QiGhn/EWhOmx75PtC2fCmF40dyYaBC/
	PMmY7zPv6ECZyVEnEmvyXZSeIDXw8N0qnHurmZu0h6EwDT25OIyvBCNcw4yBPandsdEbT3
	EYuKp2IUnYVSWxttbdK5jCXAXlfbc2L52/dZu6EhxmiExG0haOtkTnBRi4gsjWt2H7yQkg
	hmO6+ke/Z8lFQtM+b93ku9LBRmwvjVsuOqO46MRGMPB8GQSseG/sa8e6sTYYaA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=enno@nerdworks.de
From: Enno Richter <enno@nerdworks.de>
To: Eelco Chaudron <echaudron@ovn.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Antony Antony <antony.antony@secunet.com>,
	Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
	Beniamino Galvani <b.galvani@gmail.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Enno Richter <enno@nerdworks.de>
Subject: Re: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal to destination port
Date: Mon, 21 Dec 2026 17:17:23 +0100
Message-ID: <20261221161723.60358-1-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1C5185A3-AC87-4CB8-A6D2-9B49F1AFE9D1@ovn.org>
References: <20261220053559.16002-1-enno@nerdworks.de> <20261220053559.16002-3-enno@nerdworks.de> <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com> <20261221134157.14895-1-enno@nerdworks.de> <59156bb8-4337-4f69-ba93-321216016da6@redhat.com> <1C5185A3-AC87-4CB8-A6D2-9B49F1AFE9D1@ovn.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jtNh620gnzMlc5

On Mon, Dec 21, 2026 at 04:30:40PM +0100, Eelco Chaudron wrote:
> On 21 Dec 2026, at 15:21, Paolo Abeni wrote:
> 
> > At very least the above needs explicit documentation, but I really
> > suggest pursuing the explicit port-range configuration.
> 
> Hi Enno,
> 
> I agree with Paolo that excluding a specific source port in the kernel
> is not the right approach. This should be fixed in userspace, in this
> case OVS.
> 
> OVS can set IFLA_GENEVE_PORT_RANGE when it creates the Geneve device,
> for example using the same range the OVS userspace datapath already
> uses by default (32768-61000). This should still give enough entropy.
> Older kernels would need commit e1f95b1992b8 ("geneve: Allow users to
> specify source port range") backported, as Paolo mentioned.
> 
> Would you be willing to send a patch for this to ovs-dev? Setting the
> range in dpif_netlink_rtnl_create(), and checking it in the matching
> verify function, would probably be a good starting point. I'm happy
> to review it there, and we can discuss the configuration details as
> part of that review.

Hi Paolo, Eelco,

Thank you both for the clear feedback and direction.  That makes sense --
I will drop this kernel patch series and move the fix to OVS instead.

I have implemented and tested an OVS patch setting IFLA_GENEVE_PORT_RANGE
to 32768-61000 in dpif_netlink_rtnl_create() and validating it in
dpif_netlink_rtnl_geneve_verify() (with optional handling for older
kernels without IFLA_GENEVE_PORT_RANGE), and will send it to
dev@openvswitch.org shortly for review.

Thanks,
Enno
