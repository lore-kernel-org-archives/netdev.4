Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889775;
	b=uMRAwhrR6wKTyMCN2kRQTjCfWsy0PLQ55IfKSUW7zn1ESzmINSmUpF3OfG/J1Jrudn7G
	 J3XfFx9pbnMCKiETUmjSRctpUmeC4Gdde+EVb+HM89+UJkQIj+QOwmXxSvO6/i9Luox3J
	 jyYSg5BWqeQ/pFrKs68HtLwtrqwWg0YeuVwhyiHWcSy34CHCIsvU5JO4Lb5xGIL++UHNU
	 RU/QNwQKjtyPtBXklfpyioDd36DgI5L6lFU5nBd1+oOUmVvtMRl4B/XaJeDasA2vHFRC5
	 Vchs9heL5JUGnkjZzO8MD3/pCiTGEoqIMFM+Pz3kaLzQdxjMBAjbM3QpD20V+NrKnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889775;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=tG+nF2HTVDUaNFI0u9HO+t5JFJKAVWlfvtAHzeOmtwE=;
	b=jUu9r7OHecky6pzXmKShipBpDc8raCzY7zamZmT9HWqLWQ5fX5gkopy07Ao6zOMhY+uh
	 gBkAvIcRx2ODMUu5gf2MI92I3uMssQHUkbGngErYGWFk2MPEyf20hlDvK1LXdoxIbqwCF
	 MarZevijV0/jIhOKMR9r8JNpkPtN/MUC1X4tmFUYLmmygpew3rTtRe3+/tKTw/zjBLArI
	 6D+k0rKAaNzPh2Vbcw6lC1K7H9YpJS7hljea1ufsClvjkWdP5S9WTqH5svFwQAcUsb1VL
	 e33GcexsjdWB47yY5vIEQiWY+7HPWp5SUGmL9pr2Cd1qekKAC8u0QrpDmqpsIoZoPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tRPuD1Tg;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBCD606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tRPuD1Tg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2DA7E4E418FB;
	Thu, 10 Dec 2026 08:02:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E82E5604ED;
	Thu, 10 Dec 2026 08:02:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69A5B11ED06E7;
	Thu, 10 Dec 2026 09:02:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796889771; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tG+nF2HTVDUaNFI0u9HO+t5JFJKAVWlfvtAHzeOmtwE=;
	b=tRPuD1TgK3mjCt5jFO9U+RQDxyFwszfsHwWrpDga7Mrg/YBGWZJoKa5bmnh42rE6P+LJoo
	g9ue/H08jtYYswngRUQ4YIhAm0CEy4Z3n73Mrp+vJaif9df7WhUKBrISCbaZdqCiTrNYy/
	s6uN4B+MlufH3j7GZSFZFmWZM7uzMThigNtl/IpVaZfwGCNovpJZVAlRZLeyB4KEy8PXJu
	s5OsB6uhK85xK93HaWkvbrXW7JSxri+6O+66HcyU05WbdRm5fCupjvo93eT5z2N0G4QnJZ
	uSZc5Fozj/rWgTr8OVlqGkmpvZv1GCRgPTvJvyrVGMluhNYyx6g0jb9vVAOHMQ==
Message-ID: <cf1da36c-832b-4c9c-82d9-213e7d939e89@bootlin.com>
Date: Thu, 10 Dec 2026 09:02:37 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
To: Andrew Lunn <andrew@lunn.ch>, =?UTF-8?Q?Marek_Beh=C3=BAn?=
 <kabel@kernel.org>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Herve Codina <herve.codina@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>,
 Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
 Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
 <axk2gdWw1w_WudUN@solitude> <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi folks,

On 12/10/26 00:06, Andrew Lunn wrote:
> On Wed, Dec 09, 2026 at 12:14:14PM +0100, Marek Behún wrote:
>> Hi Maxime, thank you! This looks very good. One question below.
>>
>> On Fri, Dec 04, 2026 at 12:06:21PM +0100, Maxime Chevallier wrote:
>>
>> ...
>>
>>> +	wan_mux: mii-mux {
>>> +		compatible = "mii-mux-auto";
>>> +		#address-cells = <1>;
>>> +		#size-cells = <0>;
>>> +
>>> +		port@0 {
>>> +			reg = <0>;
>>> +			sfp = <&sfp>;
>>> +			takes-precedence;
>>> +		};
>>
>> SFP port takes precedence unconditionally on Omnia revisions < 32.
>> On 32+, it takes precedence by default, but this behavior can be
>> changed. I am thinking what would be the most practical solution here
>> after PHY mux supports changing the port from userspace:
>>
>> - keep the `takes-precedence` property in the device-tree, and on boards
>>   revision 32+:
>>   - remove the property
>>   - add descriptions to the GPIO pins that configure the precedence
>>
>> - add custom `mii-mux-turris-omnia` driver that takes care of the
>>   revision on Turris Omnia

What's the GPIO behaviour on newer revisions ? Do you directly select
the mux output ?

If so, there's a GPIO mux coming up in the next series.

>>
>> What are your thought about this?
>>
>> Thank you again for working on this!
> 
> I've not looked at this series....
> 
> What i do know is that the Marvell switches have the ability to
> connect some ports to either in internal PHY, or an external SERDES,
> which could be connected to an SFP cage. The mux will select which
> ever interface first gets link.
> 
> So there needs to be a reasonable degree of flexibility here to
> describe different devices behaviour.

Yes, I have such a switch (6390X with 4 combo ports) :)

The HW I have for testing this is :

Turris Omnia (old one):
-----------------------

      +-------
      |      |
      v /---SFP
MAC - MUX
        \--- PHY - RJ45

External mux, driven by SFP presence. DT looks like this:

  wan_mux: mii-mux { 
          compatible = "mii-mux-auto";
          #address-cells = <1>;
          #size-cells = <0>;
    
          port@0 {
                  reg = <0>;
                  sfp = <&sfp>;
                  takes-precedence;
          };
    
          port@1 {
                  reg = <1>;
                  phy-handle = <&phy1>;
                  phy-mode = "sgmii";
          };
  };


Macchiatobin:
-------------

        /--- RJ45
MAC - PHY
        \--- SFP

Mux inside the PHY, not represented in DT. DT looks like this:

&cp0_xmdio {
        phy0: ethernet-phy@0 {
                compatible = "ethernet-phy-ieee802.3-c45";
                reg = <0>; 
                sfp = <&sfp_eth0>;
        };
};

6390X-based board
-----------------

            +------------+
            |          /-|---SFP
            |         P4-|---RJ45
     RXAUI  |            |
MAC --------| Switch  P5-|---SFP
            |          \-|---RJ45
            |            |
            | P6/P7: same|
            +------------+

Basically, same idea as the MCBin, the mux is on the
PHY/SERDES blocks of the DSA switch. I'm not quite
sure how the DT would look like, I think we model the
PHY in DT and use the same model as 88x3310

Custom Board #1
---------------

  + --+
  |   v /--- PHY1 - RJ45
MAC - MUX
        \--- PHY2 - RJ45

The MUX is driven through a GPIO controlled by the Linux host

 mii_mux: mii-mux { 
         compatible = "mii-mux-gpio";
         mux-gpios = <&gpio0 12 GPIO_ACTIVE_HIGH>;
         #address-cells = <1>;
         #size-cells = <0>;
   
         port@0 {
                 reg = <0>;
                 phy-handle = <&phy0>;
                 phy-mode = "sgmii";
         };
   
         port@1 {
                 reg = <1>; 
                 phy-handle = <&phy1>;
                 phy-mode = "sgmii";
         };
 };

Custom Board #2
---------------

     RMII
       /--- PHY1
MAC ---+
       \--- PHY2

No Mux at all, we put one PHY in isolation when it's not used.

 mii_mux: mii-mux { 
         compatible = "mii-mux-simple";
         #address-cells = <1>;
         #size-cells = <0>;
   
         port@0 {
                 reg = <0>;
                 phy-handle = <&phy0>;
                 phy-mode = "sgmii";
         };
   
         port@1 {
                 reg = <1>; 
                 phy-handle = <&phy1>;
                 phy-mode = "sgmii";
         };
 };

Custom Board #3
---------------

      /--- PHY1
MAC---+
      \--- PHY2

Same as before, but these PHY cannot isolate (it's broken), so we
powerdown the unused PHY:


 mii_mux: mii-mux { 
         compatible = "mii-mux-simple";
         #address-cells = <1>;
         #size-cells = <0>;
   
         port@0 {
                 reg = <0>;
                 phy-handle = <&phy0>;
                 phy-mode = "sgmii";
         };
   
         port@1 {
                 reg = <1>; 
                 phy-handle = <&phy1>;
                 phy-mode = "sgmii";
         };
 };

Same exact representation as the previous one, the logic depends on
what the PHY support (isolate or no isolate)


What I'd like to support but don't have the board to test:
----------------------------------------------------------
        
        /--- SFP 
MAC - MUX
      ^ \--- PHY - RJ45
      |
MMIO -+

This seems to be the case on bananapi R4.


 mii_mux: mii-mux { 
         compatible = "vendor,device";
	 reg = <0xaddress>;
         #address-cells = <1>;
         #size-cells = <0>;
   
         port@0 {
                 reg = <0>;
                 phy-handle = <&phy0>;
                 phy-mode = "sgmii";
         };
   
         port@1 {
                 reg = <1>; 
                 phy-handle = <&phy1>;
                 phy-mode = "sgmii";
         };
 };

Custom driver, through MMIO or a syscon.

-- 

The Phy-driven mux doesnt' have a mux node in DT, as we don't
have specific HW for the muxing, it's embedded directly in the
PHY/Switch.

I've been wondering if the mux node is actually needed when we
have a MAC-side mux, maybe we can discuss that.

The current design is to only have a mux in devicetree when we mux
the MII interface directly (so, out the MAC, before the PHY).

Maxime
