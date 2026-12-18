Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553670;
	b=PMgDl3qgAJ9f9ktm1rwxm3c4sSnpxN1nZjyiDNKqhEhFDtAtn+MsVGzESFr0DknDJKV0
	 Aekk8yJlnjwtAKh0IgrSsFTDXtU7Dq9elAkCRfA1Mi/NZnOAyz+zWtJhOTKdmjG20xSfV
	 vKPX5PgbRXhVO7ykuILRDJMWO4l7bR2Qv6WCmb/MLqfcQl2s4J8u6hSD1PU7jMm0g1a/0
	 QU82lEmWxn0WxNwC6waFNbK4zTlD980eIAkMczALanmrVTimqv4umWi415qV+AtfriLDm
	 yp3JarNO8wfH7F5KUZQjcECcus43FbLjklsSQR6XXcJQjydpCVwDNDaoOjrjBaLxaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TLTv0d8gTf6kclub4Rzq8XZIywLH2WBBpTSaMWJ/sp8=;
	b=JcL8LNppzbfTEIDJhQ7JaGxyJB6oA6IWyfsTQcoLmJ+jOZAlc3j7xmjACoahcB/q2PvB
	 Fb2LbkxDsnlCEXSlWp2GicP0HTG8C7sIdqwauqN/EnUe2oktsWMs91aW0m+u+JXuDIUgk
	 XfEhkqu+ep3fgx9dNmQm4NhPEM6k+5YEb1TtVXlghsSXWHarVR4gsqn5Wudz+4nG8vpoI
	 2WC3DIj5zxwJThANeZEyIiqWxPKfigsQMjy6WesMmsabWEOXMMHCo4ymPxTqBRT0g7SgZ
	 tQ2zYeri1aGCN0sVsV8yHJovS3gma+daKFrXyUjFP5nD5a4e9eOVLweviQMjsqAQEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/I9oM82";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AA4606A323;
	Fri, 18 Dec 2026 00:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/I9oM82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3571F00ACA;
	Fri, 18 Dec 2026 00:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553670;
	bh=TLTv0d8gTf6kclub4Rzq8XZIywLH2WBBpTSaMWJ/sp8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q/I9oM82Cfpix6LHGV7uZ1g2mzUGdHBW/FzB3gAKbdrtfEJlYstWIIr2unqGAoFiN
	 EPpsSG9iKwfeKnupigpq9eYhkDKjQGhlLAbX1kJak5E43PQUZmXDGuOb1A2FdXnAJp
	 7emthHwfiGvOLOTFtvQ0TIpcZg6jP8vfvPKbPm8elOzMhszjkYyz8q+wQRUjS8b1BT
	 tzrunGRIdD+RijQ7aswMn2AguPrdvcFbiZJlUW6gwbbvP/qR5BQaGrYYvm+ioMRXqJ
	 4nw+rG6lbUhnm52g351KuZnA7JnPlS1IEtidVsmrMROBbET60zbuFxYzqq2k/rRDKm
	 n//Md2Awv5F8w==
Date: Thu, 17 Dec 2026 16:27:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: <dri-devel@lists.freedesktop.org>, <netdev@vger.kernel.org>,
 <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>, "Riana Tauro" <riana.tauro@intel.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 1/3] tools: ynl: apply display-hint to uint and sint
Message-ID: <20261217162749.3aaa221b@kernel.org>
In-Reply-To: <20261211195431.3860301-6-rodrigo.vivi@intel.com>
References: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
	<20261211195431.3860301-6-rodrigo.vivi@intel.com>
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

On Fri, 11 Dec 2026 14:54:33 -0500 Rodrigo Vivi wrote:
> The display-hint of an attribute is applied to the fixed width scalars
> when decoding, but not to the variable width uint and sint ones, which
> are still printed as plain integers. Encoding already accepts the
> formatted string for them.
> 
> Apply the display-hint to uint and sint too, so for instance an address
> with display-hint: hex is shown in hex.
> 
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  tools/net/ynl/pyynl/lib/ynl.py | 2 ++

patches to YNL itself need to go via networking trees, please

Could you split this out and post separately to netdev?
The series doesn't apply for us as is due to conflicts on the DRM
side so our CI couldn't gobble patch 1 up.
